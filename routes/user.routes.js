import express from 'express';
import userController from '../controller/user.controller.js';
import authController from '../controller/auth.controller.js';
import validateBody from '../middleware/validator.js';
import validator from '../validation/authValidation.js';

const router = express.Router();

// Public account routes: no existing session is required here.
// Signup validates registration fields before creating a user with the model's default role.
router.post(
  '/signup',
  validateBody(validator.signupPostRequestSchema),
  authController.signUp,
);
// Login uses a separate schema and verifies credentials before issuing a token.
router.post(
  '/login',
  validateBody(validator.loginPostRequestSchema),
  authController.login,
);

// Validate the email before looking up the account and sending a reset token.
router.post(
  '/forgot-password',
  validateBody(validator.forgotPasswordRequestSchema),
  authController.forgotPassword,
);
// Recovery uses the emailed token as proof, rather than requiring an existing JWT.
router.patch('/reset-password/:token', authController.resetPassword);

// Authenticated account routes: protect sets req.user for all handlers below.
router.use(authController.protect);

// Password changes additionally require the current password.
router.route('/update-password').patch(authController.updatePassword);

// Only admins can list active accounts.
router
  .route('/')
  .get(authController.restrictTo('admin'), userController.getAllUser);

// Match /me before /:id and pass the caller's ID to the shared detail handler.
router.route('/me').get(userController.getMe, userController.getUser);

// Users and admins may edit their own profile; guide roles are not included.
router.patch(
  '/update-current-user',

  authController.restrictTo('user', 'admin'),
  userController.updateCurrentUserData,
);
// For an explicit ID, DELETE is admin-only; GET allows any authenticated role.
router
  .route('/:id')
  .delete(authController.restrictTo('admin'), userController.deleteUser)
  .get(userController.getUser);

export default router;
