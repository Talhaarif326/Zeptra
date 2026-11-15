import jwt from 'jsonwebtoken';
import { promisify } from 'util';
import crypto from 'node:crypto';
import validator from '../validation/authValidation.js';
import userModel from '../models/userModel.js';
import catchAsync from '../utils/catchAsync.js';
import AppError from '../utils/appError.js';
import sendEmail from '../utils/email.js';

// Sign a JWT and return the standard success response for signup, login, and password changes.
const jwtTokenCreationAndSendingResponse = (user, statusCode, res) => {
  const token = jwt.sign({ id: user.id }, process.env.JWT_SECRET, {
    expiresIn: process.env.JWT_EXPIRES_IN,
  });
  const cookieOption = {
    expires: new Date(Date.now() + 90 * 24 * 60 * 60 * 1000),
    httpOnly: true,
  };

  if (process.env.NODE_ENV === 'production') cookieOption.secure = true;
  res.cookie('jwt', token, cookieOption);
  res.status(statusCode).json({
    status: 'success',
    token,
    data: {
      user: {
        name: user.name,
        email: user.email,
      },
    },
  });
};

// Validate registration input, create the account, then return a signed JWT.
const signUp = catchAsync(async (req, res, next) => {
  const validationResult =
    await validator.signupPostRequestSchema.safeParseAsync(req.body);

  if (validationResult.error) {
    const message = validationResult.error.issues
      .map((issue) => issue.message)
      .join(', ');
    return next(new AppError(message, 400));
  }
  const { name, email, password, confirmPassword, passwordChangedAt, role } =
    validationResult.data;
  console.log(req.body);
  console.log(role);
  const user = await userModel.create({
    name,
    email,
    password,
    confirmPassword,
    passwordChangedAt,
    role,
  });
  // Issue new JWT token and send response
  jwtTokenCreationAndSendingResponse(user, 201, res);
});

const login = catchAsync(async (req, res, next) => {
  // Validate credentials, compare the password hash, and issue a JWT on success.
  const validationResult =
    await validator.loginPostRequestSchema.safeParseAsync(req.body);

  if (validationResult.error) {
    const message = validationResult.error.issues
      .map((issue) => issue.message)
      .join(', ');
    return next(new AppError(message, 400));
  }

  const { email, password } = validationResult.data;
  // Password is excluded from normal queries, so select it for comparison.
  const user = await userModel.findOne({ email }).select('+password');

  if (!user || !(await user.correctPassword(password, user.password))) {
    return next(new AppError('Incorrect email or password', 401));
  }
  // Issue new JWT token and send response
  jwtTokenCreationAndSendingResponse(user, 201, res);
});

const protect = catchAsync(async (req, res, next) => {
  // Authenticate requests that use this middleware before reaching the handler.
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

  const existingUser = await userModel.findById(decoded.id);

  if (!existingUser) {
    return next(
      new AppError(
        'The user belonging to this token does no longer exist.',
        401,
      ),
    );
  }
  // Invalidate tokens issued before the user's most recent password change.
  if (existingUser.passwordChangedAfter(decoded.iat)) {
    return next(
      new AppError('User recently changed password. Please log in again.', 401),
    );
  }
  // Make the authenticated user available to downstream route handlers.
  req.user = existingUser;
  next();
});

// Create middleware that allows only the listed roles to continue.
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

// Create a short-lived reset token and email it to the account owner.
const forgotPassword = catchAsync(async (req, res, next) => {
  const validationResult =
    await validator.forgotPasswordRequestSchema.safeParseAsync(req.body);

  if (validationResult.error) {
    return next(new AppError('Please provide a valid email address.', 400));
  }
  const { email } = validationResult.data;

  const user = await userModel.findOne({ email });
  if (!user) {
    return next(new AppError('There is no user with that email address.', 404));
  }

  // The model stores a hash; only the raw token is included in the email.
  const resetToken = user.createForgotPasswordToken();
  await user.save({ validateBeforeSave: false });

  const resetUrl = `${req.protocol}://${req.get('host')}/reset-password/${resetToken}`;
  const message = `Forgot your password? Submit a PATCH request with your new password and passwordConfirm to: ${resetUrl}.\nIf you didn't forget your password, please ignore this email!`;

  try {
    // Send the raw token so the recipient can submit it to the reset endpoint.
    await sendEmail({
      email: user.email,
      subject: 'Your password reset token (valid for 10 min)',
      message,
    });

    res.status(200).json({
      status: 'success',
      message: 'Token sent to email!',
    });
  } catch (err) {
    user.passwordResetToken = undefined;
    user.passwordResetExpires = undefined;
    await user.save({ validateBeforeSave: false });

    return next(
      new AppError(
        'There was an error sending the email. Try again later!',
        500,
      ),
    );
  }
});

const resetPassword = catchAsync(async (req, res, next) => {
  const userProvidedtoken = req.params.token;

  if (!userProvidedtoken) {
    return next(new AppError('No token provided.', 400));
  }
  // Hash the submitted token to compare it with the value stored in the database.
  const hashedToken = crypto
    .createHash('sha256')
    .update(userProvidedtoken)
    .digest('hex');

  const user = await userModel.findOne({
    forgotPasswordToken: hashedToken,
    forgotPasswordExpires: { $gt: Date.now() },
  });

  // Accept the token only if it matches a user and has not expired.
  if (!user) {
    return next(new AppError('Token is invalid or has expired.', 400));
  }

  user.password = req.body.password;
  user.confirmPassword = req.body.confirmPassword;
  // Clear the token before saving so it cannot be used a second time.
  user.forgotPasswordToken = undefined;
  user.forgotPasswordExpires = undefined;
  await user.save();

  // Saving the password updates its change date through model middleware;
  // issue a fresh JWT so the user is logged in after resetting it.
  jwtTokenCreationAndSendingResponse(user, 201, res);
});

const updatePassword = catchAsync(async (req, res, next) => {
  // protect middleware attaches the authenticated account to the request.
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

  // Saving runs the model hooks that hash the password and record its change time.
  user.password = password;
  user.confirmPassword = confirmPassword;
  await user.save();

  // Return a fresh token because the old token is invalidated by the password change.
  jwtTokenCreationAndSendingResponse(user, 201, res);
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
