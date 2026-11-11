import express from 'express';
import tourController from '../controller/tour.controller.js';
import authController from '../controller/auth.controller.js';

const router = express.Router();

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
  .patch(tourController.updateTour)
  .delete(tourController.deleteTour);

export default router;
