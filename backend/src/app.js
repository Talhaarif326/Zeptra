import 'dotenv/config';
import express from 'express';
import path from 'path';
import { fileURLToPath } from 'url';
import morgan from 'morgan';
import rateLimit from 'express-rate-limit';
import helmet from 'helmet';
import { xss } from 'express-xss-sanitizer';
import hpp from 'hpp';

import tourRouter from './routes/tour.routes.js';
import userRouter from './routes/user.routes.js';
import reviewRouter from './routes/review.routes.js';
import bookingRouter from './routes/booking.routes.js';
import healthRouter from './routes/health.route.js';
import errorHandler from './controller/error.controller.js';
import AppError from './utils/appError.js';
import ApiResponse from './utils/apiResponse.js';

// Configure the Express application; server.js is responsible for listening on a port.
const app = express();
app.set('trust proxy', 1);

// Application middleware runs in registration order, before the resource routers.
// Set security-related HTTP response headers.
app.use(helmet());

// Log each request in development only.
if (process.env.NODE_ENV === 'development') {
  app.use(morgan('dev'));
}

// Enable nested query parameters for filters such as price[gte].
app.set('query parser', 'extended');
// Parse JSON bodies before sanitization and route-level validation.
app.use(express.json());
const fileName = fileURLToPath(import.meta.url);
const currentDir = path.dirname(fileName);
app.use(express.static(path.join(currentDir, '..', 'public')));
// Configure duplicate-parameter handling, allowing repeated values for the listed filters.
app.use(
  hpp({
    whitelist: [
      'price',
      'duration',
      'ratingsAverage',
      'maxGroupSize',
      'difficulty',
      'rating',
    ],
  }),
);
// Sanitize incoming values before controllers use them; Zod handles schema validation separately.
app.use(xss());

// Limit the number of requests from the same IP address.
const limiter = rateLimit({
  max: 100,
  windowMs: 60 * 60 * 1000, // 60 minutes
  message: new ApiResponse(
    'fail',
    429,
    'Too many requests from this IP, please try again later.',
    null,
  ),
});
app.use('/api', limiter);

// Resource routers: tours also mounts the review router for nested review URLs.
app.use('/api/v1/tours', tourRouter);
app.use('/api/v1/users', userRouter);
app.use('/api/v1/reviews', reviewRouter);
// Checkout and booking history share the same authenticated router.
app.use('/api/v1/booking', bookingRouter);
app.use('/api/v1/health', healthRouter);

// Fallback and error middleware run after resource routes.
// Forward unmatched paths to the same error handler used by controllers.
app.all('*anything', (req, res, next) => {
  const err = new AppError('Route not found', 404);
  next(err);
});

// Keep the error handler last so it can process errors from every route above.
app.use(errorHandler);

export default app;
