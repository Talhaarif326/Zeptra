import mongoose from 'mongoose';

// Each review references its author and tour instead of embedding their records.
const reviewSchema = new mongoose.Schema({
  review: {
    type: String,
    required: [true, 'Review cannot be empty!'],
  },
  rating: {
    type: Number,
    min: 1,
    max: 5,
  },
  user: {
    type: mongoose.Schema.ObjectId,
    ref: 'User',
    required: [true, 'Review must belong to a user'],
  },
  tour: {
    type: mongoose.Schema.ObjectId,
    ref: 'Tour',
    required: [true, 'Review must belong to a tour'],
  },
  createdAt: {
    type: Date,
    default: Date.now,
  },
});

// This optional compound index is disabled; the schema allows repeat reviews.
// reviewSchema.index({ user: 1, tour: 1 }, { unique: true });

// Query middleware: like the tour's guides hook, this populates a reference on find queries.
// Include the author's name, email, and role alongside the review.
reviewSchema.pre(/^find/, function () {
  this.populate({
    path: 'user',
    select: 'name email role',
  });
});

const Review = mongoose.model('Review', reviewSchema);

export default Review;
