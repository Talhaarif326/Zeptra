import mongoose from 'mongoose';

const tourSchema = new mongoose.Schema(
  {
    name: {
      type: String,
      required: [true, 'Name is required'],
      unique: true,
    },
    duration: {
      type: Number,
    },
    maxGroupSize: {
      type: Number,
    },
    ratingsAverage: {
      type: Number,
    },
    rating: {
      type: Number,
      default: 4.5,
    },
    difficulty: {
      type: String,
      required: [true, 'Difficulty is required'],
    },
    price: {
      type: Number,
      required: [true, 'Price is required'],
    },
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
    image: {
      type: [String],
    },
    startDates: [Date],
    createdAt: {
      type: Date,
      default: Date.now(),
    },
  },
  {
    toJSON: { virtuals: true },
    toObject: { virtuals: true },
  },
);
tourSchema.virtual('durationWeeks').get(function () {
  return this.duration / 7;
});

const TourModel = mongoose.model('Tour', tourSchema);
export default TourModel;
