import mongoose from 'mongoose';
import tourModel from './tourModel.js';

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

// Compound unique index: MongoDB enforces uniqueness on the (user, tour) pair.
// A user can review different tours, and a tour can have reviews from different users.
// Existing duplicate pairs must be resolved before MongoDB can build this index.
reviewSchema.index({ user: 1, tour: 1 }, { unique: true });

// Query middleware: like the tour's guides hook, this populates a reference on find queries.
// Include the author's name and photo alongside the review.
reviewSchema.pre(/^find/, function () {
  this.populate({
    path: 'user',
    select: 'name photo',
  });
});

// Model static: Review.calcAverageRating(tourId) summarizes all reviews for one tour.
// Unlike an instance method, `this` here is the Review model, not an individual review.
reviewSchema.statics.calcAverageRating = async function (tourId) {
  const stats = await this.aggregate([
    {
      $match: { tour: tourId },
    },
    {
      // Count every matching review; $avg uses only numeric ratings.
      $group: {
        _id: '$tour',
        averageRating: { $avg: '$rating' },
        ratingQuantity: { $sum: 1 },
      },
    },
  ]);
  // Store the summary on the tour so reads need not aggregate the reviews again.
  if (stats.length > 0) {
    await tourModel.findByIdAndUpdate(tourId, {
      ratingsAverage: stats[0].averageRating,
      ratingsQuantity: stats[0].ratingQuantity,
    });
  } else {
    // Removing the last review leaves no group; restore the tour's default rating and count.
    await tourModel.findByIdAndUpdate(tourId, {
      ratingsAverage: 4.5,
      ratingsQuantity: 0,
    });
  }
};

// Document middleware: after a save, the review itself supplies the tour ID.
reviewSchema.post('save', async function () {
  // The document's constructor is the Review model that owns the static method.
  // This hook starts the async recalculation without waiting for its completion.
  await this.constructor.calcAverageRating(this.tour);
});

// Paired query hooks: findByIdAndUpdate and findByIdAndDelete do not run save hooks.
// Before the write, clone the query to read the matching review without executing the write.
reviewSchema.pre(/^findOneAnd/, async function () {
  this.reviewDoc = await this.clone().findOne();
});

// After the write, the saved reference identifies the tour even if the review was deleted.
reviewSchema.post(/^findOneAnd/, async function () {
  // This assumes the pre-hook found a review; a missing match needs a separate guard.
  // As in the save hook, the recalculation promise is not awaited or returned.
  await this.reviewDoc.constructor.calcAverageRating(this.reviewDoc.tour);
});

const Review = mongoose.model('Review', reviewSchema);

export default Review;
