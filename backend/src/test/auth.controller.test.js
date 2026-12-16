import { describe, it, expect, beforeAll, beforeEach, afterAll } from 'vitest';
import request from 'supertest';
import app from '../app.js';
import User from '../models/userModel.js';
import setupDb from './db.setup.js';

describe('Auth Routes (POST /api/v1/users/login)', () => {
  beforeAll(async () => {
    process.env.JWT_SECRET = 'this-is-a-test-secret';
    process.env.JWT_EXPIRES_IN = '1h';
    await setupDb.connectTestDb();
  });

  beforeEach(async () => {
    await setupDb.clearTestDb();
  });

  afterAll(async () => {
    await setupDb.stopTestDb();
  });

  it('should return a 200 status code and a valid token', async () => {
    // Arrange
    // Set up inputs and any required test data.

    // Seed test data
    await User.create({
      name: 'Test User',
      email: 'test@example.com',
      password: 'password123',
      confirmPassword: 'password123',
    });

    // Act
    const response = await request(app).post('/api/v1/users/login').send({
      email: 'test@example.com',
      password: 'password123',
    });

    // Assert
    expect(response.status).toBe(200);
    expect(response.body.data.user.email).toBe('test@example.com');
    expect(response.body.status).toBe('success');
    expect(response.body.message).toBe('Logged in successfully.');
    expect(response.body.data.token).toBeDefined();
    expect(response.body.data.user.name).toBe('Test User');
  });

  it('should return a 401 status code and an error message for invalid credentials', async () => {
    // Arrange
    // Set up inputs and any required test data.

    // Seed test data
    await User.create({
      name: 'Test User',
      email: 'test@example.com',
      password: 'password123',
      confirmPassword: 'password123',
    });

    // Act
    const response = await request(app).post('/api/v1/users/login').send({
      email: 'test@example.com',
      password: 'wrongpassword',
    });

    // Assert
    expect(response.status).toBe(401);
    expect(response.body.status).toBe('fail');
    expect(response.body.message).toBe('Incorrect email or password');
    expect(response.body.data).toBe(null);
  });
});

describe('Auth Routes (POST /api/v1/users/signup)', () => {
  beforeAll(async () => {
    process.env.JWT_SECRET = 'this-is-a-test-secret';
    process.env.JWT_EXPIRES_IN = '1h';
    await setupDb.connectTestDb();
  });

  beforeEach(async () => {
    await setupDb.clearTestDb();
  });

  afterAll(async () => {
    await setupDb.stopTestDb();
  });

  it('should return a 201 status code and a valid user object', async () => {
    // Arrange
    // Set up inputs and any required test data.

    // Act
    const response = await request(app).post('/api/v1/users/signup').send({
      name: 'Talha Arif',
      email: 'test1@gmail.com',
      password: 'pass1234',
      confirmPassword: 'pass1234',
    });

    // Assert
    expect(response.status).toBe(201);
    expect(response.body.status).toBe('success');
    expect(response.body.message).toBe('Account created successfully.');
    expect(response.body.data.user.name).toBe('Talha Arif');
    expect(response.body.data.user.email).toBe('test1@gmail.com');
    expect(response.body.data.token).toBeDefined();
    expect(response.body).toMatchObject({});
  });

  it('Should return a 500 for exisiting user', async () => {
    // Arrange
    // Set up inputs and any required test data.

    await User.create({
      name: 'Test User',
      email: 'test@example.com',
      password: 'password123',
      confirmPassword: 'password123',
    });

    // Act
    const response = await request(app).post('/api/v1/users/signup').send({
      name: 'Test User',
      email: 'test@example.com',
      password: 'password123',
      confirmPassword: 'password123',
    });

    // Assert
    expect(response.status).toBe(409);
    expect(response.body.status).toBe('fail');
    expect(response.body.message).toBe(
      'An account with this email already exists.',
    );
    expect(response.body.data).toBe(null);
  });

  it('should return 400 for invalid email type', async () => {
    // Arrange
    // Set up inputs and any required test data.

    // Act
    const response = await request(app).post('/api/v1/users/signup').send({
      name: 'Test User',
      email: 'invalid-email',
      password: 'password123',
      confirmPassword: 'password123',
    });

    // Assert
    expect(response.status).toBe(400);
    expect(response.body.message).toBe('Please provide a valid email');
    expect(response.body.status).toBe('fail');
    expect(response.body.data).toBe(null);
  });

  it('should return 400 for  password mismatch', async () => {
    // Arrange
    // Set up inputs and any required test data.

    // Act
    const response = await request(app).post('/api/v1/users/signup').send({
      name: 'Test User',
      email: 'test@example.com',
      password: 'password123',
      confirmPassword: 'password456',
    });

    // Assert
    expect(response.status).toBe(400);
    expect(response.body.message).toBe('Passwords must match');
    expect(response.body.status).toBe('fail');
    expect(response.body.data).toBe(null);
  });
});
