import express from 'express';
import tourController from '../controller/tour.controller.js';
import authController from '../controller/auth.controller.js';
import reviewRouter from './review.routes.js';
import uploadMiddleware from '../middleware/uploadMiddleware.js';

const router = express.Router();

// The nested router applies its own access rules before this router's protect boundary.
router.use('/:tourId/reviews', reviewRouter);

// Public reads: register named paths before /:id so they are not treated as tour IDs.
// The top-five alias supplies list options before calling the usual list handler.
router
  .route('/top-5-cheap')
  .get(tourController.topTourAlias, tourController.getAllTours);

// Summarize qualifying tours by difficulty.
router.route('/tour-stats').get(tourController.getTourStats);

// Group departures by month for the requested year.
router.route('/monthly-plan/:year').get(tourController.getMonthlyPlan);

// Fetch one tour with its reviews without requiring a login.
router.route('/:id').get(tourController.getTourById);

// Public radius search: latlng is latitude,longitude; use mi or km for the distance.
router
  .route('/within/:distance/:latlng/:unit')
  .get(tourController.getToursWithin);

// Public distance listing: return tour names and distances from the supplied point.
router.route('/distances/:latlng/:unit').get(tourController.getToursDistances);

// Authenticated routes: list and create accept any active account; changes by ID require admin.
router.use(authController.protect);

router
  .route('/')
  .get(tourController.getAllTours)
  .post(
    uploadMiddleware.uploadTourImages,
    uploadMiddleware.setTourImagesFileName,
    tourController.createTour,
  );

router
  .route('/:id')
  // PATCH updates the selected tour; DELETE permanently removes it.
  .patch(authController.restrictTo('admin'), tourController.updateTour)
  .delete(authController.restrictTo('admin'), tourController.deleteTour);

export default router;
