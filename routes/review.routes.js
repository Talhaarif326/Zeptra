import express from 'express';
import reviewController from '../controller/review.controller.js';
import authController from '../controller/auth.controller.js';
import validator from '../validation/reviewValidation.js';
import validateBody from '../middleware/validator.js';

// Keep the parent route's :tourId when reviews are accessed through a tour.
const router = express.Router({ mergeParams: true });
router.route('/create-review').post(
  authController.protect,
  authController.restrictTo('user'),
  // Validate supplied fields before filling missing IDs from the URL and login.
  validateBody(validator.ReviewPostRequestSchema),
  reviewController.setTourUserIDs,
  reviewController.createReview,
);
router
  .route('/:id')
  .patch(
    authController.protect,
    authController.restrictTo('user'),
    validateBody(validator.ReviewPatchRequestSchema),
    reviewController.updateReview,
  )
  .delete(
    authController.protect,
    authController.restrictTo('admin'),
    reviewController.deleteReview,
  );
router.route('/').get(reviewController.getAllReviews);

export default router;
