// Forward rejected async route-handler promises to Express error middleware.
const catchAsync = function (fn) {
  return (req, res, next) => {
    fn(req, res, next).catch(next);
  };
};

export default catchAsync;
