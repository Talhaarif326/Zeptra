import express from 'express';
import userController from '../controller/user.controller.js';
import authController from '../controller/auth.controller.js';

const router = express.Router();

// Authentication endpoints are separate from the file-backed user CRUD routes.
router.post('/signup', authController.signUp);
router.post('/login', authController.login);

// Start password recovery, then submit a new password with the emailed token.
router.post('/forgot-password', authController.forgotPassword);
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
// Users can deactivate only their own account after authenticating.
router.delete(
  '/delete-current-user',
  authController.protect,
  userController.deleteUser,
);

export default router;
