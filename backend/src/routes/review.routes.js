import express from 'express';
import reviewController from '../controller/review.controller.js';
import authController from '../controller/auth.controller.js';
import validator from '../validation/reviewValidation.js';
import validateBody from '../middleware/validator.js';

// Keep the parent route's :tourId when reviews are accessed through a tour.
const router = express.Router({ mergeParams: true });

// Public read: list all reviews, or start with the parent tour on the nested route.
router.route('/').get(reviewController.getAllReviews);

// Authenticated writes: identify the caller before any role check below.
router.use(authController.protect);

// Creation is limited to the user role on both mounts of this router.
router.route('/create-review/:tourId').post(
  authController.restrictTo('user'),
  // Validate supplied fields before filling missing IDs from the URL and login.
  validateBody(validator.ReviewPostRequestSchema),
  reviewController.setTourUserIDs,
  reviewController.createReview,
);
router
  .route('/:id')
  // A user may change text or rating; the shared update handler matches by ID alone.
  .patch(
    authController.restrictTo('user'),
    validateBody(validator.ReviewPatchRequestSchema),
    reviewController.checkReviewOwnership,
    reviewController.updateReview,
  )
  // Admins and users may delete by ID; this route does not check authorship.
  .delete(
    authController.restrictTo('admin', 'user'),
    reviewController.checkReviewOwnership,
    reviewController.deleteReview,
  );

export default router;
