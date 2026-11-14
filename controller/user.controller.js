import catchAsync from '../utils/catchAsync.js';
import AppError from '../utils/appError.js';
import userModel from '../models/userModel.js';

const filterReqBody = (reqBody, ...allowedFields) => {
  // Whitelist profile fields so callers cannot change roles or account status.
  const newReqBody = {};
  Object.keys(reqBody).forEach((el) => {
    if (allowedFields.includes(el)) {
      newReqBody[el] = reqBody[el];
    }
  });
  return newReqBody;
};

const getAllUser = catchAsync(async (req, res, next) => {
  // The model's find middleware excludes deactivated accounts.
  const users = await userModel.find();
  res.status(200).json({
    status: 'success',
    results: users.length,
    data: users,
  });
});

const updateCurrentUserData = catchAsync(async (req, res, next) => {
  // Use the authenticated user's ID; clients cannot choose another account.
  const { id } = req.user;
  const { password, confirmPassword } = req.body;

  // Password changes have their own endpoint and require the current password.
  if (password || confirmPassword) {
    return next(new AppError('This Route is not For changing Password', 400));
  }

  const filteredReqBody = filterReqBody(req.body, 'name', 'email');
  const updatedUser = await userModel.findByIdAndUpdate(id, filteredReqBody, {
    new: true,
    runValidators: true,
  });

  if (!updatedUser) {
    return next(new AppError('User not found.', 404));
  }

  res.status(200).json({
    status: 'success',
    data: updatedUser,
  });
});

const deleteUser = catchAsync(async (req, res, next) => {
  // Deactivate the authenticated account instead of permanently deleting it.
  const { id } = req.user;

  const deletedUser = await userModel.findByIdAndUpdate(id, { active: false });

  if (!deletedUser) {
    return next(new AppError('User not found.', 404));
  }

  res.status(204).json({
    status: 'success',
    data: null,
  });
});

export default { updateCurrentUserData, getAllUser, deleteUser };
