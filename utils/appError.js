// Represent expected application failures with an HTTP status and safe message.
class AppError extends Error {
  constructor(message, statusCode) {
    super(message);
    this.statusCode = statusCode;
    this.status = `${statusCode}`.startsWith('4') ? 'fail' : 'error';
    this.operational = true;

    // Keep the stack trace focused on where this application error was created.
    Error.captureStackTrace(this, this.constructor);
  }
}

export default AppError;
