import { describe, it, expect } from 'vitest';
import request from 'supertest';
import app from '../../../../src/app.js';
import User from '../../../../src/models/userModel.js';
import setupTestDatabase from '../../../support/testDatabase.js';

setupTestDatabase();

describe('POST /api/v1/users/signup', () => {
  it('creates an account and returns a token', async () => {
    const response = await request(app).post('/api/v1/users/signup').send({
      name: 'Talha Arif',
      email: 'test1@gmail.com',
      password: 'pass1234',
      confirmPassword: 'pass1234',
    });

    expect(response.status).toBe(201);
    expect(response.body.status).toBe('success');
    expect(response.body.message).toBe('Account created successfully.');
    expect(response.body.data.user).toMatchObject({
      name: 'Talha Arif',
      email: 'test1@gmail.com',
    });
    expect(response.body.data.token).toBeDefined();
  });

  it('returns 409 for an existing user', async () => {
    await User.create({
      name: 'Test User',
      email: 'test@example.com',
      password: 'password123',
      confirmPassword: 'password123',
    });

    const response = await request(app).post('/api/v1/users/signup').send({
      name: 'Test User',
      email: 'test@example.com',
      password: 'password123',
      confirmPassword: 'password123',
    });

    expect(response.status).toBe(409);
    expect(response.body.status).toBe('fail');
    expect(response.body.message).toBe(
      'An account with this email already exists.',
    );
    expect(response.body.data).toBe(null);
  });

  it('returns 400 for an invalid email', async () => {
    const response = await request(app).post('/api/v1/users/signup').send({
      name: 'Test User',
      email: 'invalid-email',
      password: 'password123',
      confirmPassword: 'password123',
    });

    expect(response.status).toBe(400);
    expect(response.body.message).toBe('Please provide a valid email');
    expect(response.body.status).toBe('fail');
    expect(response.body.data).toBe(null);
  });

  it('returns 400 when passwords do not match', async () => {
    const response = await request(app).post('/api/v1/users/signup').send({
      name: 'Test User',
      email: 'test@example.com',
      password: 'password123',
      confirmPassword: 'password456',
    });

    expect(response.status).toBe(400);
    expect(response.body.message).toBe('Passwords must match');
    expect(response.body.status).toBe('fail');
    expect(response.body.data).toBe(null);
  });
});
