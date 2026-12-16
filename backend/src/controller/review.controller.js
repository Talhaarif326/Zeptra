import Review from '../models/reviewModel.js';
import AppError from '../utils/appError.js';

import factory from './handlerFactory.js';

// Route middleware: prepare review-specific fields before the shared create handler runs.
const setTourUserIDs = (req, res, next) => {
  // Fill missing references from the request context; supplied IDs take precedence.
  if (req.params.tourId) {
    req.body.tour = req.params.tourId;
  }

  req.body.user = req.user.id;

  next();
};

const checkReviewOwnership = async (req, res, next) => {
  const review = await Review.findById(req.params.id);

  if (!review) {
    return next(new AppError('No review found with that ID', 404));
  }
  const ownerId = String(review.user._id ?? review.user);

  if (req.user.role !== 'admin' && ownerId !== req.user.id) {
    return next(new AppError('you can only update your own reviews', 403));
  }

  next();
};

// Review handlers: bind the shared CRUD operations to the Review model.
// The same list handler serves standalone and nested review routes.
const getAllReviews = factory.getAll(Review);

// Apply the parsed PATCH fields to the review selected by :id.
const updateReview = factory.updateOne(Review);
// Save the parsed body after setTourUserIDs fills missing references.
const createReview = factory.createOne(Review);
// Permanently remove the review selected by :id.
const deleteReview = factory.deleteOne(Review);

export default {
  createReview,
  getAllReviews,
  updateReview,
  deleteReview,
  checkReviewOwnership,

  setTourUserIDs,
};
