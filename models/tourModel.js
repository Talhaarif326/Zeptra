import mongoose from 'mongoose';

// eslint-disable-next-line import/no-extraneous-dependencies, n/no-unpublished-import
import slugify from 'slugify';

// Describe the tour fields, validation, and serialization behavior.
const tourSchema = new mongoose.Schema(
  {
    name: {
      type: String,
      required: [true, 'Name is required'],
      unique: true,
      trim: true,
    },
    duration: {
      type: Number,
    },
    maxGroupSize: {
      type: Number,
      min: [2, 'Min group size must be at least 2'],
      max: [100, 'Max group size must be at most 100'],
    },
    ratingsQuantity: {
      type: Number,
      default: 0,
    },
    ratingsAverage: {
      type: Number,
      default: 4.5,
      min: [1, 'Rating must be above 1.0'],
      max: [5, 'Rating must be below 5.0'],
    },
    difficulty: {
      type: String,
      required: {
        enum: ['easy', 'medium', 'difficult'],
        message: "Difficulty must be either 'easy', 'medium', or 'difficult'",
      },
    },
    price: {
      type: Number,
      required: [true, 'Price is required'],
    },
    priceDiscount: {
      type: Number,
      validate: {
        validator: function (val) {
          return val < this.price;
        },
        message: 'Discount price ({VALUE}) should be below regular price',
      },
    },
    guides: [
      {
        type: mongoose.Schema.ObjectId,
        ref: 'User',
      },
    ],
    summary: {
      type: String,
      required: [true, 'A tour must have summary'],
    },
    description: {
      type: String,
    },
    imageCover: {
      type: String,
      required: [true, 'A tour must have cover image'],
    },
    images: {
      type: [String],
    },
    startDates: [Date],
    createdAt: {
      type: Date,
      default: Date.now(),
    },
    slug: {
      type: String,
      unique: true,
    },
    secretTour: {
      type: Boolean,
      default: false,
    },
    startLocation: {
      type: {
        type: String,
        default: 'Point',
        enum: ['Point'],
      },
      coordinates: [Number],
      address: String,
      description: String,
    },
    locations: [
      {
        type: {
          type: String,
          default: 'Point',
          enum: ['Point'],
        },
        coordinates: [Number],
        address: String,
        description: String,
        day: Number,
      },
    ],
  },
  {
    toJSON: { virtuals: true },
    toObject: { virtuals: true },
  },
);

// Virtual properties

//virtual duration calculation
tourSchema.virtual('durationWeeks').get(function () {
  // Expose a derived duration without storing a redundant database field.
  return this.duration / 7;
});

// Match reviews by their tour reference without storing an array of review IDs here.
tourSchema.virtual('reviews', {
  ref: 'Review',
  localField: '_id',
  foreignField: 'tour',
});

tourSchema.pre('save', function () {
  // Keep the URL-friendly slug in sync whenever a tour is saved.
  this.slug = slugify(this.name, { lower: true });
});

// Query middlewares

// Hide secret tours from ordinary find and aggregation queries.
tourSchema.pre(/^find/, function () {
  this.find({ secretTour: { $ne: true } });
});

tourSchema.pre(/^(find)/, function () {
  this.populate({
    path: 'guides',
    select: 'name email role',
  });
});

// Aggregation Middleware
tourSchema.pre('aggregate', function () {
  this.pipeline().unshift({ $match: { secretTour: { $ne: true } } });
});

const TourModel = mongoose.model('Tour', tourSchema);
export default TourModel;
