import jwt from 'jsonwebtoken';
import { promisify } from 'util';
import validator from '../validation/authValidation.js';
import userModel from '../models/userModel.js';
import catchAsync from '../utils/catchAsync.js';
import AppError from '../utils/appError.js';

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
  const { name, email, password, confirmPassword, passwordChangedAt } =
    validationResult.data;
  const user = await userModel.create({
    name,
    email,
    password,
    confirmPassword,
    passwordChangedAt,
  });
  const token = jwt.sign({ id: user._id }, process.env.JWT_SECRET, {
    expiresIn: process.env.JWT_EXPIRES_IN,
  });
  res.status(201).json({
    status: 'success',
    token,
  });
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

  const token = jwt.sign({ id: user._id }, process.env.JWT_SECRET, {
    expiresIn: process.env.JWT_EXPIRES_IN,
  });

  res.status(200).json({
    status: 'success',
    token,
  });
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

  const userExist = await userModel.findById(decoded.id);

  if (!userExist) {
    return next(
      new AppError(
        'The user belonging to this token does no longer exist.',
        401,
      ),
    );
  }
  // Invalidate tokens issued before the user's most recent password change.
  if (userExist.passwordChangedAfter(decoded.iat)) {
    return next(
      new AppError('User recently changed password. Please log in again.', 401),
    );
  }
  // Make the authenticated user available to downstream route handlers.
  req.user = userExist;
  next();
});

export default { signUp, login, protect };
