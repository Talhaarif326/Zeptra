import AppError from './appError.js';

// The route supplies its Zod schema once; Express runs the returned middleware per request.
const validateBody = (schema) => (req, res, next) => {
  const validationResult = schema.safeParse(req.body);
  if (validationResult.error) {
    const message = validationResult.error.issues
      .map((issue) => issue.message)
      .join(', ');
    return next(new AppError(message, 400));
  }
  // Downstream handlers see Zod's parsed fields, including any defaults or transformations.
  req.body = validationResult.data;
  next();
};

export default validateBody;
