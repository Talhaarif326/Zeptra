import jwt from 'jsonwebtoken';
import User from '../../src/models/userModel.js';
import Tour from '../../src/models/tourModel.js';
import Review from '../../src/models/reviewModel.js';

export const createReviewTestContext = async () => {
  const user = await User.create({
    name: 'Test User',
    email: 'reviewer@example.com',
    password: 'password123',
    confirmPassword: 'password123',
    role: 'user',
  });
  const token = jwt.sign({ id: user._id }, process.env.JWT_SECRET, {
    expiresIn: process.env.JWT_EXPIRES_IN,
  });
  const tour = await Tour.create({
    name: 'a minimum of 10 characters',
    duration: 5,
    maxGroupSize: 10,
    difficulty: 'easy',
    price: 497,
    summary: 'Test summary',
    imageCover: 'test.jpg',
    startLocation: {
      type: 'Point',
      coordinates: [-80.128473, 25.781842],
    },
    locations: [
      {
        _id: '5c88fa8cf4afda39709c2959',
        description: 'Lummus Park Beach',
        type: 'Point',
        coordinates: [-80.128473, 25.781842],
      },
    ],
  });

  return { user, token, tour };
};

export const createSavedReview = async (user, tour) =>
  Review.create({
    review: 'Original review',
    rating: 3,
    user: user._id,
    tour: tour._id,
  });
