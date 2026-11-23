import AppError from '../utils/appError.js';

// Database error translators: map known database failures to HTTP 400 errors.
// A cast error means a value could not be converted to the type required by the schema.
const handleCastErrorDB = (err) => {
  const message = `Invalid ${err.path}: ${err.value}`;
  return new AppError(message, 400);
};

// Report a value rejected by a unique index (MongoDB error 11000).
const handleDuplicateErrorDB = (err) => {
  const value = err.errmsg.match(/"([^"]+)"/)[1];

  const message = `Duplicate field value: ${value}`;
  return new AppError(message, 400);
};

// Combine Mongoose field validation failures into one response message.
const handleValidationError = (err) => {
  const errors = Object.values(err.errors).map((el) => el.message);
  const message = `Invalid Data input.${errors.join('. ')}`;
  return new AppError(message, 400);
};

// JWT error translators: both return 401 but distinguish invalid and expired tokens.
// Verification failed for a reason other than expiry.
const handleJsonWebTokenError = () => {
  const message = 'Invalid token. Please log in again.';
  return new AppError(message, 401);
};
// The token's expiry time has passed; the caller needs to sign in again.
const handleJsonWebTokenExpireError = () => {
  const message = 'Token has expired. Please log in again.';
  return new AppError(message, 401);
};

// Response helpers: choose how much error detail to return for the current environment.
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

// Express recognizes error middleware by its four parameters; app.js registers this last.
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
