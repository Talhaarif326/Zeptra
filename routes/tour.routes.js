import express from 'express';
import tourController from '../controller/tour.controller.js';
import authController from '../controller/auth.controller.js';
import reviewRouter from './review.routes.js';

const router = express.Router();

// Reuse the standalone review routes under a specific tour.
router.use('/:tourId/reviews', reviewRouter);

// Alias route configures top-five query defaults before reusing the list handler.
router
  .route('/top-5-cheap')
  .get(tourController.topTourAlias, tourController.getAllTours);

router.route('/tour-stats').get(tourController.getTourStats);
router.route('/monthly-plan/:year').get(tourController.getMonthlyPlan);

// Protect tour listing; the other tour operations currently use their handlers directly.
router
  .route('/')
  .get(authController.protect, tourController.getAllTours)
  .post(tourController.createTour);

router
  .route('/:id')
  .get(tourController.getTourById)
  // Editing or deleting a tour requires both a valid JWT and the admin role.
  .patch(
    authController.protect,
    authController.restrictTo('admin'),
    tourController.updateTour,
  )
  .delete(
    authController.protect,
    authController.restrictTo('admin'),
    tourController.deleteTour,
  );

export default router;
