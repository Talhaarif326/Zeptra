import jwt from 'jsonwebtoken';
import validator from '../validation/authValidation.js';
import userModel from '../models/userModel.js';
import catchAsync from '../utils/catchAsync.js';
import AppError from '../utils/appError.js';

const signUp = catchAsync(async (req, res, next) => {
  const validationResult =
    await validator.signupPostRequestSchema.safeParseAsync(req.body);

  if (validationResult.error) {
    const message = validationResult.error.issues
      .map((issue) => issue.message)
      .join(', ');
    return next(new AppError(message, 400));
  }
  const { name, email, password, confirmPassword } = validationResult.data;
  const user = await userModel.create({
    name,
    email,
    password,
    confirmPassword,
  });
  const token = jwt.sign({ id: user._id }, process.env.JWT_SECRET, {
    expiresIn: process.env.JWT_EXPIRES_IN,
  });
  res.status(201).json({
    status: 'success',
    token,
  });
});

const login = async (req, res, next) => {
  const validationResult =
    await validator.loginPostRequestSchema.safeParseAsync(req.body);

  if (validationResult.error) {
    const message = validationResult.error.issues
      .map((issue) => issue.message)
      .join(', ');
    return next(new AppError(message, 400));
  }

  const { email, password } = validationResult.data;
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
};

export default { signUp, login };
