import Review from '../models/reviewModel.js';

import factory from './handlerFactory.js';

// Route middleware: prepare review-specific fields before the shared create handler runs.
const setTourUserIDs = (req, res, next) => {
  // Fill missing references from the request context; supplied IDs take precedence.
  if (!req.body.tour) {
    req.body.tour = req.params.tourId;
  }

  if (!req.body.user) {
    req.body.user = req.user.id;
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

  setTourUserIDs,
};
