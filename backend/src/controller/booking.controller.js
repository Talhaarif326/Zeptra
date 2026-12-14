import Stripe from 'stripe';
import catchAsync from '../utils/catchAsync.js';
import TourModel from '../models/tourModel.js';
import ApiResponse from '../utils/apiResponse.js';
import BookingModel from '../models/bookingModel.js';

// Create the payment intent using the stored tour price and authenticated user.
const createPaymentIntent = catchAsync(async (req, res) => {
  const { id } = req.user;

  const { tourId } = req.params;

  const tour = await TourModel.findById(tourId);

  if (!tour) {
    return res
      .status(404)
      .json(new ApiResponse('fail', 404, 'Tour not found', null));
  }

  const stripeClient = new Stripe(process.env.STRIPE_SECRET_KEY);
  const stripePaymentIntentId = await stripeClient.paymentIntents.create({
    // Stripe expects USD amounts in cents.
    amount: tour.price * 100,
    currency: 'usd',
    automatic_payment_methods: {
      enabled: true,
    },
    // Keep the booking references on Stripe for the later confirmation request.
    metadata: {
      tourId: tourId,
      userId: id,
    },
  });
  // PaymentSheet uses the client secret; confirmation uses the intent ID.
  res.status(200).json(
    new ApiResponse('success', 200, 'Payment intent created', {
      clientSecret: stripePaymentIntentId.client_secret,
      paymentIntentId: stripePaymentIntentId.id,
      price: tour.price,
    }),
  );
});

// Verify payment with Stripe before creating a local booking record.
const confirmPayment = catchAsync(async (req, res) => {
  const { paymentIntentId } = req.body;

  if (!paymentIntentId) {
    return res
      .status(400)
      .json(
        new ApiResponse('fail', 400, 'Payment intent ID is required', null),
      );
  }

  const stripeClient = new Stripe(process.env.STRIPE_SECRET_KEY);
  const paymentIntent =
    await stripeClient.paymentIntents.retrieve(paymentIntentId);

  if (paymentIntent.status !== 'succeeded') {
    return res
      .status(400)
      .json(new ApiResponse('fail', 400, 'Payment failed', null));
  }

  const { userId, tourId } = paymentIntent.metadata;

  // const price = paymentIntent.amount / 100;

  // Only the user recorded on the intent may confirm this booking.
  if (userId !== req.user.id) {
    return res
      .status(403)
      .json(
        new ApiResponse(
          'fail',
          403,
          'Unauthorized to confirm this payment',
          null,
        ),
      );
  }

  // Look for an existing booking before attempting another insert.
  const existingBooking = await BookingModel.findOne({ paymentIntentId });

  if (existingBooking) {
    return res
      .status(400)
      .json(
        new ApiResponse(
          'success',
          200,
          'Booking already exists for this payment',
          existingBooking,
        ),
      );
  }
  // Use the references retrieved from Stripe rather than IDs supplied in the body.
  const booking = await BookingModel.create({
    userId: userId,
    tourId: tourId,
    paymentIntentId,
  });

  res
    .status(201)
    .json(
      new ApiResponse('success', 201, 'Booking created successfully', booking),
    );
});

// Use the authenticated account for ownership, even if the client supplies a user ID.
const getMyBookings = catchAsync(async (req, res) => {
  const userBookings = await BookingModel.find({
    userId: req.user.id,
  }).populate({
    // Keep the tourId key but return the tour details the booking card needs.
    path: 'tourId',
    select: 'name startLocation imageCover createdAt',
  });
  if (userBookings.length === 0) {
    return res
      .status(404)
      .json(
        new ApiResponse('fail', 404, 'No bookings found for this user', null),
      );
  }

  res
    .status(200)
    .json(
      new ApiResponse(
        'success',
        200,
        'Bookings fetched successfully',
        userBookings,
      ),
    );
});

export default { createPaymentIntent, confirmPayment, getMyBookings };
