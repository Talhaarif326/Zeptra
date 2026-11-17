import 'dotenv/config';
import express from 'express';
import morgan from 'morgan';
import rateLimit from 'express-rate-limit';
import helmet from 'helmet';
import { xss } from 'express-xss-sanitizer';
import hpp from 'hpp';

import tourRouter from './routes/tour.routes.js';
import userRouter from './routes/user.routes.js';
import reviewRouter from './routes/review.routes.js';
import errrorHandler from './controller/error.controller.js';
import AppError from './utils/appError.js';

// Configure the Express application; server.js is responsible for listening on a port.
const app = express();

// Log HTTP requests in development to make local debugging easier.

app.use(helmet());

if (process.env.NODE_ENV === 'development') {
  app.use(morgan('dev'));
}

// Parse request bodies and mount feature-specific API routes.
app.set('query parser', 'extended');
app.use(express.json());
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
app.use(xss());

// Limit the number of requests from the same IP address.
const limiter = rateLimit({
  max: 100,
  windowMs: 60 * 60 * 1000, // 60 minutes
  message: 'Too many requests from this IP, please try again later.',
});
app.use('/api', limiter);

app.use('/api/v1/tours', tourRouter);
app.use('/api/v1/users', userRouter);
app.use('/api/v1/reviews', reviewRouter);

// Turn unmatched URLs into errors handled by the global error middleware.
app.all('*anything', (req, res, next) => {
  const err = new AppError('Route not found', 404);
  next(err);
});

// Keep the error handler last so it can process errors from every route above.
app.use(errrorHandler);

export default app;
