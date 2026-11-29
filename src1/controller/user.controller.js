import ApiResponse from '../utils/apiResponse.js';
import catchAsync from '../utils/catchAsync.js';
import AppError from '../utils/appError.js';
import userModel from '../models/userModel.js';
import factory from './handlerFactory.js';

// Plain helper: returns a new object; unlike middleware, it does not receive next.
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

  res
    .status(200)
    .json(
      new ApiResponse(
        'success',
        200,
        'Profile updated successfully.',
        updatedUser,
      ),
    );
});
// Route middleware: adapt /me to getOne's :id contract without trusting a client ID.
const getMe = (req, res, next) => {
  req.params.id = req.user.id;
  next();
};
// Model-bound handlers: the router supplies the access rules for these operations.
// Read one user by the ID supplied by /me or /:id.
const getUser = factory.getOne(userModel);
// List matching users using the shared filter, sort, projection, and pagination steps.
const getAllUser = factory.getAll(userModel);
// The shared handler permanently removes the account rather than setting active to false.
const deleteUser = factory.deleteOne(userModel);

export default {
  updateCurrentUserData,
  getAllUser,
  deleteUser,
  getUser,
  getMe,
};
