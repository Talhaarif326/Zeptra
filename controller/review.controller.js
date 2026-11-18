import Review from '../models/reviewModel.js';

import factory from './handlerFactory.js';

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

// The same list handler serves standalone and nested review routes.
const getAllReviews = factory.getAll(Review);

const updateReview = factory.updateOne(Review);
const createReview = factory.createOne(Review);
const deleteReview = factory.deleteOne(Review);

export default {
  createReview,
  getAllReviews,
  updateReview,
  deleteReview,

  setTourUserIDs,
};
