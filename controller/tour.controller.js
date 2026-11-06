import TourModel from '../models/tour.model.js';
import ApiFeatures from '../utils/apiFeatures.js';
import catchAsync from '../utils/catchAsync.js';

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

const getAllTours = catchAsync(async (req, res) => {
  // destructuring the req.query
  const queryOptions = { ...req.query, ...req.topTours };
  const queryObj = { ...req.query };

  const apiFeature = new ApiFeatures(TourModel.find(), queryObj, queryOptions);
  apiFeature.filtering();
  apiFeature.querySorting();
  apiFeature.fieldLimiting();
  apiFeature.pagination();

  const Tours = await apiFeature.query;
  return res.status(200).json({
    status: 'success',
    result: Tours.length,
    data: Tours,
  });
});

const getTourById = catchAsync(async (req, res) => {
  const tour = await TourModel.findById(req.params.id);
  if (!tour) {
    return res.status(404).json({
      status: 'error',
      message: 'Tour not found',
    });
  }
  return res.status(200).json({
    status: 'success',
    data: tour,
  });
});

const createTour = catchAsync(async (req, res) => {
  const newTour = await TourModel.create(req.body);
  return res.status(201).json({
    status: 'success',
    data: newTour,
  });
});

const updateTour = catchAsync(async (req, res) => {
  const tour = await TourModel.findByIdAndUpdate(req.params.id, req.body, {
    returnDocument: 'after',
    runValidators: true,
  });
  if (!tour) {
    return res.status(404).json({
      status: 'error',
      message: 'Tour not found',
    });
  }
  return res.status(200).json({
    status: 'success',
    data: tour,
  });
});

const deleteTour = catchAsync(async (req, res) => {
  const tour = await TourModel.findByIdAndDelete(req.params.id);
  if (!tour) {
    return res.status(404).json({
      status: 'error',
      message: 'Tour not found',
    });
  }
  return res.status(204).json({
    status: 'success',
    data: null,
  });
});

const getTourStats = catchAsync(async (req, res) => {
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

const getMonthlyPlan = catchAsync(async (req, res) => {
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

export default {
  getAllTours,
  getTourById,
  createTour,
  updateTour,
  deleteTour,
  topTourAlias,
  getTourStats,
  getMonthlyPlan,
};
