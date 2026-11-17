import express from 'express';
import reviewController from '../controller/review.controller.js';
import authController from '../controller/auth.controller.js';

const router = express.Router({ mergeParams: true });
router
  .route('/create-review')
  .post(
    authController.protect,
    authController.restrictTo('user'),
    reviewController.createReview,
  );
router.route('/').get(reviewController.getAllReviews);

export default router;
