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
    // Review hooks recalculate these stored fields from the tour's reviews.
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
    // A schema validator compares the discount with the document price on save.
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

// Virtuals: durationWeeks is computed locally; reviews is resolved by populate().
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

// Document middleware: `this` is the tour being saved.
// Generate the slug on save; findByIdAndUpdate does not run this hook.
tourSchema.pre('save', function () {
  this.slug = slugify(this.name, { lower: true });
});

// Query middleware: both pre hooks modify find-family queries before execution.
// Exclude secret tours from lookups, including find-based updates and deletions.
tourSchema.pre(/^find/, function () {
  this.find({ secretTour: { $ne: true } });
});

// Populate each guide's name and photo on matching queries.
tourSchema.pre(/^(find)/, function () {
  this.populate({
    path: 'guides',
    select: 'name photo',
  });
});

// Aggregate middleware: `this` is the aggregation, not a query or document.
// Exclude secret tours from both reports and distance searches.
tourSchema.pre('aggregate', function () {
  const firstStage = this.pipeline()[0];

  if (firstStage && firstStage.$geoNear) {
    // MongoDB requires $geoNear first, so merge visibility into its own filter.
    // Preserve any other conditions already supplied by the distance query.
    firstStage.$geoNear.query = {
      ...firstStage.$geoNear.query,
      secretTour: { $ne: true },
    };
  } else {
    // Ordinary report pipelines can safely begin with a visibility $match.
    this.pipeline().unshift({ $match: { secretTour: { $ne: true } } });
  }
});

// Tour indexes: these declarations describe how MongoDB can look up and order tours.
// Support queries sorted by price ascending and then ratingsAverage descending.
// The index does not itself apply a sort to query results.
tourSchema.index({ price: 1, ratingsAverage: -1 });
// Enforce unique generated slugs and support direct slug lookups in MongoDB.
tourSchema.index({ slug: 1 }, { unique: true });

// Index GeoJSON start points for spherical searches, including the required $geoNear lookup.
tourSchema.index({ startLocation: '2dsphere' });

const TourModel = mongoose.model('Tour', tourSchema);
export default TourModel;
