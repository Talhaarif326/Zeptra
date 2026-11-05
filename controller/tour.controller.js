import TourModel from '../models/tour.model.js';
import ApiFeatures from '../utils/apiFeatures.js';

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

const getAllTours = async (req, res) => {
  try {
    // destructuring the req.query
    const queryOptions = { ...req.query, ...req.topTours };
    const queryObj = { ...req.query };

    const apiFeature = new ApiFeatures(
      TourModel.find(),
      queryObj,
      queryOptions,
    );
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
  } catch (error) {
    res.status(400).json({
      status: 'fail',
      message: error,
    });
  }
};

const getTourById = async (req, res) => {
  try {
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
  } catch (error) {
    res.status(400).json({
      status: 'fail',
      message: error,
    });
  }
};

const createTour = async (req, res) => {
  try {
    const newTour = await TourModel.create(req.body);
    return res.status(201).json({
      status: 'success',
      data: newTour,
    });
  } catch (error) {
    res.status(400).json({
      status: 'fail',
      message: error.message,
    });
  }
};

const updateTour = async (req, res) => {
  try {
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
  } catch (error) {
    res.status(400).json({
      status: 'fail',
      message: error,
    });
  }
};

const deleteTour = async (req, res) => {
  try {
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
  } catch (error) {
    res.status(400).json({
      status: 'fail',
      message: error,
    });
  }
};

const getTourStats = async (req, res) => {
  try {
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
  } catch (error) {
    res.status(400).json({
      status: 'fail',
      message: error.message,
    });
  }
};

const getMonthlyPlan = async (req, res) => {
  try {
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
  } catch (error) {
    res.status(400).json({
      status: 'fail',
      message: error.message,
    });
  }
};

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
