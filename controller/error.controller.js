import AppError from '../utils/appError.js';

// Convert database-specific failures into safe, client-facing application errors.
const handleCastErrorDB = (err) => {
  const message = `Invalid ${err.path}: ${err.value}`;
  return new AppError(message, 400);
};

const handleDuplicateErrorDB = (err) => {
  const value = err.errmsg.match(/"([^"]+)"/)[1];

  const message = `Duplicate field value: ${value}`;
  return new AppError(message, 400);
};

const handleValidationError = (err) => {
  const errors = Object.values(err.errors).map((el) => el.message);
  const message = `Invalid Data input.${errors.join('. ')}`;
  return new AppError(message, 400);
};

const handleJsonWebTokenError = () => {
  const message = 'Invalid token. Please log in again.';
  return new AppError(message, 401);
};
const handleJsonWebTokenExpireError = () => {
  const message = 'Token has expired. Please log in again.';
  return new AppError(message, 401);
};

const sendDevErrors = (err, res) => {
  // Development responses include details useful for debugging.
  res.status(err.statusCode).json({
    status: err.status,
    message: err.message,
    error: err,
    stack: err.stack,
  });
};

const sendProdErrors = (err, res) => {
  // Expose expected application errors, but hide unexpected internal failures.
  if (err.operational) {
    res.status(err.statusCode).json({
      status: err.status,
      message: err.message,
    });
  } else {
    res.status(500).json({
      status: 'Error',
      message: 'something went wrong!',
    });
  }
};

const globalErrorHandler = (err, req, res, next) => {
  // Ensure every error has the fields used by the response helpers.
  err.statusCode = err.statusCode || 500;
  err.status = err.status || 'error';

  if (process.env.NODE_ENV === 'development') {
    sendDevErrors(err, res);
  } else if (process.env.NODE_ENV === 'production') {
    let error = err;

    // Translate known library errors into operational errors before responding.
    if (error.name === 'CastError') error = handleCastErrorDB(error);

    if (error.code === 11000) error = handleDuplicateErrorDB(error);

    if (error.name === 'ValidationError') error = handleValidationError(error);
    if (error.name === 'JsonWebTokenError') error = handleJsonWebTokenError();
    if (error.name === 'TokenExpiredError')
      error = handleJsonWebTokenExpireError();

    sendProdErrors(error, res);
  }
};

export default globalErrorHandler;
