import { describe, it, expect } from 'vitest';
import request from 'supertest';
import crypto from 'node:crypto';
import app from '../../../../src/app.js';
import User from '../../../../src/models/userModel.js';
import setupTestDatabase from '../../../support/testDatabase.js';

setupTestDatabase();

describe('Password recovery', () => {
  it('sends a reset token for an existing account', async () => {
    await User.create({
      name: 'Test User',
      email: 'test@example.com',
      password: 'password123',
      confirmPassword: 'password123',
    });

    const response = await request(app)
      .post('/api/v1/users/forgot-password')
      .send({ email: 'test@example.com' });

    expect(response.status).toBe(200);
    expect(response.body.status).toBe('success');
    expect(response.body.message).toBe('Token sent to email!');
    expect(response.body.data).toBe(null);
  });

  it('returns 404 when the account does not exist', async () => {
    const response = await request(app)
      .post('/api/v1/users/forgot-password')
      .send({ email: 'test@example.com' });

    expect(response.status).toBe(404);
    expect(response.body.status).toBe('fail');
    expect(response.body.message).toBe(
      'There is no user with that email address.',
    );
    expect(response.body.data).toBe(null);
  });

  it('resets the password with a valid token', async () => {
    const plainOtp = '123456';
    const hashedOtp = crypto
      .createHash('sha256')
      .update(plainOtp)
      .digest('hex');

    await User.create({
      name: 'Test User',
      email: 'test@example.com',
      password: 'password123',
      confirmPassword: 'password123',
      forgotPasswordhashedOtp: hashedOtp,
      forgotPasswordExpires: Date.now() + 10 * 60 * 1000,
    });

    const response = await request(app)
      .patch(`/api/v1/users/reset-password/${plainOtp}`)
      .send({
        password: 'newpassword123',
        confirmPassword: 'newpassword123',
      });

    expect(response.status).toBe(201);
    expect(response.body.status).toBe('success');
    expect(response.body.message).toBe('Password reset successfully.');
    expect(response.body.data.token).toBeDefined();
    expect(response.body.data.user).toMatchObject({
      name: 'Test User',
      email: 'test@example.com',
    });
  });

  it('returns 400 for an invalid or expired token', async () => {
    const plainOtp = '123456';
    const hashedOtp = crypto
      .createHash('sha256')
      .update(plainOtp)
      .digest('hex');

    await User.create({
      name: 'Test User',
      email: 'test@example.com',
      password: 'password123',
      confirmPassword: 'password123',
      forgotPasswordhashedOtp: hashedOtp,
      forgotPasswordExpires: Date.now() + 10 * 60 * 1000,
    });

    const response = await request(app)
      .patch('/api/v1/users/reset-password/invalidotp')
      .send({
        password: 'newpassword123',
        confirmPassword: 'newpassword123',
      });

    expect(response.status).toBe(400);
    expect(response.body.status).toBe('fail');
    expect(response.body.message).toBe('Token is invalid or has expired.');
    expect(response.body.data).toBe(null);
  });
});
