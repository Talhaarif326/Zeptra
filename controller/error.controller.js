const errorHandler = (err, req, res, next) => {
  err.StatusCode = err.statusCode || 500;
  err.Status = err.Status || 'error';
  res.status(err.statusCode).json({
    status: err.Status,
    message: err.message,
  });
  next();
};

export default errorHandler;
