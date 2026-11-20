import TourModel from '../models/tourModel.js';
import catchAsync from '../utils/catchAsync.js';
import factory from './handlerFactory.js';
import AppError from '../utils/appError.js';

// Route middleware: set the top-five options, then continue into the shared list handler.
const topTourAlias = (req, res, next) => {
  Object.defineProperty(req, 'topTours', {
    value: {
      limit: 5,
      sort: 'price,-rating',
    },
    writable: true,
    enumerable: true,
    configurable: true,
  });

  next();
};

// Report handlers: both run aggregation pipelines rather than the CRUD list query.
const getTourStats = catchAsync(async (req, res, next) => {
  // Aggregate high-rated tours into difficulty groups and summarize their prices.
  const stats = await TourModel.aggregate([
    {
      $match: {
        ratingsAverage: { $gte: 4.5 },
      },
    },
    {
      $group: {
        _id: '$difficulty',
        numTours: { $sum: 1 },
        averageRating: { $avg: '$ratingsAverage' },
        maxPrice: { $max: '$price' },
        minPrice: { $min: '$price' },
        averagePrice: { $avg: '$price' },
      },
    },
    { $sort: { averagePrice: 1 } },
  ]);
  return res.status(200).json({
    status: 'success',
    result: stats.length,
    data: stats,
  });
});

const getMonthlyPlan = catchAsync(async (req, res, next) => {
  // Group tour start dates by month for the requested year.
  const year = req.params.year * 1;
  const allMonths = [
    '',
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];
  const plan = await TourModel.aggregate([
    {
      $unwind: '$startDates',
    },
    {
      $match: {
        startDates: {
          $gte: new Date(`${year}-01-01`),
          $lte: new Date(`${year}-12-31`),
        },
      },
    },
    {
      $group: {
        _id: { $month: '$startDates' },
        Tours: { $push: '$name' },
      },
    },
    {
      $sort: { _id: 1 },
    },
    {
      $addFields: {
        month: {
          $arrayElemAt: [
            allMonths,
            '$_id', // index 0 is the empty string
          ],
        },
      },
    },
    {
      $project: {
        _id: 0,
      },
    },
  ]);
  return res.status(200).json({
    status: 'success',
    result: plan.length,
    data: plan,
  });
});

const getToursWithin = catchAsync(async (req, res, next) => {
  const { distance, latlng, unit } = req.params;

  if (!distance || !latlng || !unit) {
    return next(
      new AppError(
        'Please provide distance, latitude, longitude, and unit',
        400,
      ),
    );
  }
  const [lat, lng] = latlng.split(',').map(Number);

  // Convert distance to radians based on the unit.
  const radius = unit === 'mi' ? distance / 3963.2 : distance / 6378.1;

  // Find tours within the specified distance.
  const tours = await TourModel.find({
    startLocation: {
      $geoWithin: {
        $centerSphere: [[lng, lat], radius],
      },
    },
  });

  res.status(200).json({
    status: 'success',
    result: tours.length,
    data: tours,
  });
});

// Tour CRUD handlers: bind each shared operation to TourModel.
// Both the ordinary list and top-five alias use this handler.
const getAllTours = factory.getAll(TourModel);

// Only the detail route asks the factory to populate the tour's reviews.
const getTourById = factory.getOne(TourModel, 'reviews');

// Update a tour by ID.
const updateTour = factory.updateOne(TourModel);

// Create a new tour.
const createTour = factory.createOne(TourModel);

// Delete a tour by ID.
const deleteTour = factory.deleteOne(TourModel);

export default {
  getAllTours,
  getTourById,
  createTour,
  updateTour,
  deleteTour,
  topTourAlias,
  getTourStats,
  getMonthlyPlan,
  getToursWithin,
};
