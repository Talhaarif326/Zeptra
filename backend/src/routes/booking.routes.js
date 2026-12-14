import express from 'express';
import bookingController from '../controller/booking.controller.js';
import authController from '../controller/auth.controller.js';

const router = express.Router();

// Authentication supplies req.user before either payment handler runs.
// This first endpoint prepares checkout; the second verifies payment and saves the booking.
router
  .route('/:tourId/create-payment-intent')
  .post(authController.protect, bookingController.createPaymentIntent);

router
  .route('/confirm-payment')
  .post(authController.protect, bookingController.confirmPayment);

router.route('/').get(authController.protect, bookingController.getMyBookings);

export default router;
