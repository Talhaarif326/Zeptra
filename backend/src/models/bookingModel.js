import mongoose from 'mongoose';

// Link a booking to its user and tour, with timestamps for creation and updates.
const bookingSchema = new mongoose.Schema(
  {
    userId: {
      type: mongoose.Schema.Types.ObjectId,
      ref: 'User',
      required: true,
    },
    tourId: {
      type: mongoose.Schema.Types.ObjectId,
      ref: 'Tour',
      required: true,
    },

    // Stripe reference used when saving and looking up confirmed bookings.
    paymentIntentId: {
      type: String,
      unique: true,
    },
  },
  {
    timestamps: true,
  },
);

const Booking = mongoose.model('Booking', bookingSchema);
export default Booking;
