import jwt from 'jsonwebtoken';
import { promisify } from 'util';
import crypto from 'node:crypto';
import userModel from '../models/userModel.js';
import catchAsync from '../utils/catchAsync.js';
import AppError from '../utils/appError.js';
import sendEmail from '../utils/email.js';
import ApiResponse from '../utils/apiResponse.js';

// Sign a JWT and return the standard success response for signup, login, and password changes.
const jwtTokenCreationAndSendingResponse = (user, statusCode, res, message) => {
  const token = jwt.sign({ id: user.id }, process.env.JWT_SECRET, {
    expiresIn: process.env.JWT_EXPIRES_IN,
  });
  const cookieOption = {
    expires: new Date(Date.now() + 90 * 24 * 60 * 60 * 1000),
    httpOnly: true,
  };

  if (process.env.NODE_ENV === 'production') cookieOption.secure = true;
  res.cookie('jwt', token, cookieOption);
  res.status(statusCode).json(
    new ApiResponse('success', statusCode, message, {
      token,
      user: { name: user.name, email: user.email },
    }),
  );
};

// Public session handlers: both issue a JWT, but only signup creates a user.
// Copy registration fields explicitly so the model assigns the role and change timestamp.
const signUp = catchAsync(async (req, res, next) => {
  const { name, email, password, confirmPassword } = req.body;
  const existingUser = await userModel.findOne({ email });

  if (existingUser) {
    return next(
      new AppError('An account with this email already exists.', 409),
    );
  }

  const user = await userModel.create({
    name,
    email,
    password,
    confirmPassword,
  });
  // Issue new JWT token and send response
  jwtTokenCreationAndSendingResponse(
    user,
    201,
    res,
    'Account created successfully.',
  );
});

// Authenticate an existing account without revealing which credential was incorrect.
const login = catchAsync(async (req, res, next) => {
  const { email, password } = req.body;
  // Password is excluded from normal queries, so select it for comparison.
  const user = await userModel.findOne({ email }).select('+password');

  if (!user || !(await user.correctPassword(password, user.password))) {
    return next(new AppError('Incorrect email or password', 401));
  }
  // Issue new JWT token and send response
  jwtTokenCreationAndSendingResponse(user, 200, res, 'Logged in successfully.');
});

// Access middleware: protect establishes identity; restrictTo checks that identity's role.
// Authenticate the bearer token and attach the matching active user to the request.
const protect = catchAsync(async (req, res, next) => {
  let token;
  // Read the token only from a Bearer authorization header.
  if (
    req.headers.authorization &&
    req.headers.authorization.startsWith('Bearer')
  ) {
    token = req.headers.authorization.split(' ')[1];
  }
  // Reject requests without a token before attempting JWT verification.
  if (!token) {
    return next(
      new AppError('You are not logged in. Please log in to get access.', 401),
    );
  }
  // Verify the token signature and expiry, then use its user ID to load the account.
  const decoded = await promisify(jwt.verify)(token, process.env.JWT_SECRET);

  const existingUser = await userModel
    .findById(decoded.id)
    .select('+passwordChangedAt');

  if (!existingUser) {
    return next(
      new AppError(
        'The user belonging to this token does no longer exist.',
        401,
      ),
    );
  }
  // This comparison needs passwordChangedAt, which the default user query excludes.
  if (existingUser.passwordChangedAfter(decoded.iat)) {
    return next(
      new AppError('User recently changed password. Please log in again.', 401),
    );
  }
  // Make the authenticated user available to downstream route handlers.
  req.user = existingUser;
  next();
});

// Run after protect: check the account's role, not ownership of the target document.
const restrictTo = function (...roles) {
  return (req, res, next) => {
    if (!roles.includes(req.user.role)) {
      return next(
        new AppError('You do not have permission to perform this action.', 403),
      );
    }
    next();
  };
};

// Password handlers: recovery uses an emailed token; a signed-in change uses the current password.
// Start recovery by storing a token hash and emailing the raw token.
const forgotPassword = catchAsync(async (req, res, next) => {
  const { email } = req.body;

  const user = await userModel.findOne({ email });
  if (!user) {
    return next(new AppError('There is no user with that email address.', 404));
  }

  // The model stores a hash; only the raw token is included in the email.
  const otp = user.createForgotPasswordToken();

  await user.save({ validateBeforeSave: false });

  // const resetUrl = `${req.protocol}://${req.get('host')}/reset-password/${otp}`;
  const message =
    `Forgot your password? Use the verification code below to reset your password:\n\n` +
    `${otp}\n\n` +
    `This code is valid for 10 minutes.\n` +
    `If you didn't forget your password, please ignore this email!`;

  try {
    // Send the raw token so the recipient can submit it to the reset endpoint.
    await sendEmail({
      email: user.email,
      subject: 'Your password reset token (valid for 10 min)',
      message,
    });

    res
      .status(200)
      .json(new ApiResponse('success', 200, 'Token sent to email!', null));
  } catch (err) {
    user.forgotPasswordhashedOtp = undefined;
    user.forgotPasswordExpires = undefined;
    await user.save({ validateBeforeSave: false });

    return next(
      new AppError(
        'There was an error sending the email. Try again later!',
        500,
      ),
    );
  }
});

// Finish recovery only when the submitted token matches an unexpired hash.
const resetPassword = catchAsync(async (req, res, next) => {
  const userProvidedOtp = req.params.token;

  if (!userProvidedOtp) {
    return next(new AppError('No token provided.', 400));
  }
  // Hash the submitted token to compare it with the value stored in the database.
  const hashedOtp = crypto
    .createHash('sha256')
    .update(userProvidedOtp)
    .digest('hex');

  const user = await userModel.findOne({
    forgotPasswordhashedOtp: hashedOtp,
    forgotPasswordExpires: { $gt: Date.now() },
  });

  // Accept the token only if it matches a user and has not expired.
  if (!user) {
    return next(new AppError('Token is invalid or has expired.', 400));
  }

  user.password = req.body.password;
  user.confirmPassword = req.body.confirmPassword;
  // Clear the token before saving so it cannot be used a second time.
  user.forgotPasswordhashedOtp = undefined;
  user.forgotPasswordExpires = undefined;
  await user.save();

  // Saving the password updates its change date through model middleware;
  // issue a fresh JWT so the user is logged in after resetting it.
  jwtTokenCreationAndSendingResponse(
    user,
    201,
    res,
    'Password reset successfully.',
  );
});

// Change the signed-in user's password after verifying their current one.
const updatePassword = catchAsync(async (req, res, next) => {
  const { id } = req.user;
  const { currentPassword, password, confirmPassword } = req.body;

  // Require all credentials before querying the account or changing its password.
  if (!id)
    return next(
      new AppError('You are not logged in! Please log in to get access.', 401),
    );

  if (!currentPassword || !password || !confirmPassword)
    return next(new AppError('Please provide all required fields.', 400));

  // Password hashes are excluded from normal queries, so explicitly select it.
  const user = await userModel.findById(id).select('+password');

  // Verify the current password before allowing a change.
  if (!(await user.correctPassword(currentPassword, user.password))) {
    return next(new AppError('Your current password is wrong.', 401));
  }
  if (password !== confirmPassword) {
    return next(new AppError('Passwords do not match.', 400));
  }

  // Saving runs the model hooks that hash the password and record its change time.
  user.password = password;
  user.confirmPassword = confirmPassword;
  await user.save();

  // Return a token issued after the new password was saved.
  jwtTokenCreationAndSendingResponse(
    user,
    201,
    res,
    'Password updated successfully.',
  );
});

export default {
  signUp,
  login,
  protect,
  restrictTo,
  forgotPassword,
  resetPassword,
  updatePassword,
};
