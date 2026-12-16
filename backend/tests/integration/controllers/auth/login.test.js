import { describe, it, expect } from 'vitest';
import request from 'supertest';
import app from '../../../../src/app.js';
import User from '../../../../src/models/userModel.js';
import setupTestDatabase from '../../../support/testDatabase.js';

setupTestDatabase();

describe('POST /api/v1/users/login', () => {
  it('returns a valid token for valid credentials', async () => {
    await User.create({
      name: 'Test User',
      email: 'test@example.com',
      password: 'password123',
      confirmPassword: 'password123',
    });

    const response = await request(app).post('/api/v1/users/login').send({
      email: 'test@example.com',
      password: 'password123',
    });

    expect(response.status).toBe(200);
    expect(response.body.status).toBe('success');
    expect(response.body.message).toBe('Logged in successfully.');
    expect(response.body.data.user).toMatchObject({
      name: 'Test User',
      email: 'test@example.com',
    });
    expect(response.body.data.token).toBeDefined();
  });

  it('returns 401 for invalid credentials', async () => {
    await User.create({
      name: 'Test User',
      email: 'test@example.com',
      password: 'password123',
      confirmPassword: 'password123',
    });

    const response = await request(app).post('/api/v1/users/login').send({
      email: 'test@example.com',
      password: 'wrongpassword',
    });

    expect(response.status).toBe(401);
    expect(response.body.status).toBe('fail');
    expect(response.body.message).toBe('Incorrect email or password');
    expect(response.body.data).toBe(null);
  });
});
