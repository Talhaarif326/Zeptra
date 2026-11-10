import 'dotenv/config';
import express from 'express';
import morgan from 'morgan';

import tourRouter from './routes/tour.routes.js';
import userRouter from './routes/user.routes.js';
import errrorHandler from './controller/error.controller.js';
import AppError from './utils/appError.js';

const app = express();

if (process.env.NODE_ENV === 'development') {
  app.use(morgan('dev'));
}

app.set('query parser', 'extended');
app.use(express.json());

app.use('/api/v1/tours', tourRouter);
app.use('/api/v1/users', userRouter);

app.all('*anything', (req, res, next) => {
  const err = new AppError('Route not found', 404);
  next(err);
});

app.use(errrorHandler);

export default app;
