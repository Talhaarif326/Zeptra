import { describe, it, expect } from 'vitest';
import request from 'supertest';
import app from '../../../../src/app.js';
import setupTestDatabase from '../../../support/testDatabase.js';
import {
  createReviewTestContext,
  createSavedReview,
} from '../../../support/review.fixtures.js';

setupTestDatabase();

describe('POST /api/v1/reviews/create-review/:tourId', () => {
  it('creates a review for the authenticated user', async () => {
    const { user, token, tour } = await createReviewTestContext();

    const response = await request(app)
      .post(`/api/v1/reviews/create-review/${tour._id}`)
      .set('Authorization', `Bearer ${token}`)
      .send({ review: 'test', rating: 1 });

    expect(response.status).toBe(201);
    expect(response.body).toMatchObject({
      status: 'success',
      statusCode: 201,
      message: 'Created successfully.',
      data: {
        review: 'test',
        rating: 1,
        user: user._id.toString(),
        tour: tour._id.toString(),
      },
    });
  });
});

describe('GET /api/v1/reviews', () => {
  it('returns the reviews', async () => {
    const { user, tour } = await createReviewTestContext();
    await createSavedReview(user, tour);

    const response = await request(app).get('/api/v1/reviews');

    expect(response.status).toBe(200);
    expect(response.body.message).toBe('Fetched successfully.');
    expect(response.body.data).toHaveLength(1);
    expect(response.body.data[0].review).toBe('Original review');
  });
});
