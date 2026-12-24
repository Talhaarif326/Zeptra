import catchAsync from '../utils/catchAsync.js';
import ApiResponse from '../utils/apiResponse.js';

const healthCheck = catchAsync(async (req, res) => {
  res
    .status(200)
    .json(new ApiResponse(200, 'success', 'Health check passed', null));
});

export default healthCheck;
