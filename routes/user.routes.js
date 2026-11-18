import express from 'express';
import userController from '../controller/user.controller.js';
import authController from '../controller/auth.controller.js';
import validateBody from '../middleware/validator.js';
import validator from '../validation/authValidation.js';

const router = express.Router();

// Signup and login share validation middleware but use different request schemas.
router.post(
  '/signup',
  validateBody(validator.signupPostRequestSchema),
  authController.signUp,
);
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
router.patch('/reset-password/:token', authController.resetPassword);

// Password changes require authentication and current-password verification.
router.patch(
  '/update-password/',
  authController.protect,
  authController.updatePassword,
);

// List active users; user creation is available through the signup endpoint.
router.route('/').get(userController.getAllUser);

router.patch(
  '/update-current-user',
  authController.protect,
  userController.updateCurrentUserData,
);
// This route requires login but does not limit deletion to the caller's own ID.
router.delete('/:id', authController.protect, userController.deleteUser);

export default router;
