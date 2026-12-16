import { describe, it, expect } from 'vitest';
import request from 'supertest';
import app from '../../../../src/app.js';
import setupTestDatabase from '../../../support/testDatabase.js';
import {
  createReviewTestContext,
  createSavedReview,
} from '../../../support/review.fixtures.js';

setupTestDatabase();

describe('Review updates and deletion', () => {
  it('updates a review', async () => {
    const { user, token, tour } = await createReviewTestContext();
    const review = await createSavedReview(user, tour);

    const response = await request(app)
      .patch(`/api/v1/reviews/${review._id}`)
      .set('Authorization', `Bearer ${token}`)
      .send({ review: 'Updated review' });

    expect(response.status).toBe(200);
    expect(response.body.message).toBe('Updated successfully.');
    expect(response.body.data.review).toBe('Updated review');
  });

  it('deletes a review', async () => {
    const { user, token, tour } = await createReviewTestContext();
    const review = await createSavedReview(user, tour);

    const response = await request(app)
      .delete(`/api/v1/reviews/${review._id}`)
      .set('Authorization', `Bearer ${token}`);

    expect(response.status).toBe(200);
    expect(response.body.message).toBe('Deleted successfully.');
    expect(response.body.data).toBe(null);
  });
});
