import TourModel from '../models/tour.model.js';

const getAllTours = async (req, res) => {
  try {
    // destructring the req.query
    const queryObj = { ...req.query };

    // 1A query filtering
    const excludedParameters = ['sort', 'page', 'limit', 'fields'];
    excludedParameters.forEach((element) => {
      delete queryObj[element];
    });

    // 1B advanced query filtering
    let queryString = JSON.stringify(queryObj);
    queryString = queryString.replace(
      /\b(gte|gt|lte|lt)/g,
      (match) => `$${match}`,
    );

    let query = TourModel.find(JSON.parse(queryString));

    // 2 query sorting
    if (req.query.sort) {
      const SortBy = req.query.sort.split(',').join(' ');
      query = query.sort(SortBy);
    } else {
      query = query.sort('-createdAt');
    }

    //3 feild limiting
    if (req.query.fields) {
      const fields = req.query.fields.split(',').join(' ');
      query = query.select(fields);
    } else {
      query = query.select('-__v');
    }

    const Tours = await query;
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
      message: error,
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

export default {
  getAllTours,
  getTourById,
  createTour,
  updateTour,
  deleteTour,
};
