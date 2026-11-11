import express from 'express';
import userController from '../controller/user.controller.js';
import authController from '../controller/auth.controller.js';

const router = express.Router();

// Authentication endpoints are separate from the file-backed user CRUD routes.
router.post('/signup', authController.signUp);
router.post('/login', authController.login);

// Map collection and ID-specific HTTP methods to their controller handlers.
router
  .route('/')
  .get(userController.getAllUsers)
  .post(userController.createUser);

router
  .route('/:id')
  .get(userController.getUserById)
  .patch(userController.updateUser)
  .delete(userController.deleteUser);

export default router;
