import Review from '../models/reviewModel.js';
import catchAsync from '../utils/catchAsync.js';
import AppError from '../utils/appError.js';
import validator from '../validation/reviewValidation.js';

const getAllReviews = catchAsync(async (req, res, next) => {
  let filter = {};
  if (req.params.tourId) {
    filter = { tour: req.params.tourId };
  }
  const reviews = await Review.find(filter);
  res.status(200).json({
    status: 'success',
    result: reviews.length,
    data: reviews,
  });
});

const createReview = catchAsync(async (req, res, next) => {
  const validationResult = validator.ReviewPostRequestSchema.safeParse(
    req.body,
  );

  if (validationResult.error) {
    const message = validationResult.error.issues
      .map((issue) => issue.message)
      .join(', ');
    return next(new AppError(message, 400));
  }

  if (!validationResult.data.tour) {
    validationResult.data.tour = req.params.tourId;
  }

  if (!validationResult.data.user) {
    validationResult.data.user = req.user.id;
  }

  const review = await Review.create(validationResult.data);

  res.status(201).json({
    status: 'success',
    data: {
      review,
    },
  });
});

export default { createReview, getAllReviews };
