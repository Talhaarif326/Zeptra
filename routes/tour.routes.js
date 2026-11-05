import express from 'express';
import tourController from '../controller/tour.controller.js';

const router = express.Router();

router
  .route('/top-5-cheap')
  .get(tourController.topTourAlias, tourController.getAllTours);

router.route('/tour-stats').get(tourController.getTourStats);
router.route('/monthly-plan/:year').get(tourController.getMonthlyPlan);

router
  .route('/')
  .get(tourController.getAllTours)
  .post(tourController.createTour);

router
  .route('/:id')
  .get(tourController.getTourById)
  .patch(tourController.updateTour)
  .delete(tourController.deleteTour);

export default router;
