import ApiResponse from '../utils/apiResponse.js';
import catchAsync from '../utils/catchAsync.js';
import AppError from '../utils/appError.js';
import ApiFeatures from '../utils/apiFeatures.js';

// Handler factories bind a model when routes are built; Express calls the returned handler per request.
// Write handlers: create reads the body; update and delete select a document by :id.
// Permanently delete the document, or forward a 404 if no document matched.
const deleteOne = (model) =>
  catchAsync(async (req, res, next) => {
    const doc = await model.findByIdAndDelete(req.params.id);

    if (!doc) {
      return next(new AppError('No document found with that ID', 404));
    }

    // A 200 response can carry the JSON envelope; 204 would discard its body.
    res
      .status(200)
      .json(new ApiResponse('success', 200, 'Deleted successfully.', null));
  });

// Route middleware prepares req.body so creation needs no resource-specific logic.
const createOne = (model) =>
  catchAsync(async (req, res, next) => {
    console.log('body: 🔥', req.body);
    const doc = await model.create(req.body).select('-__v');
    res
      .status(201)
      .json(new ApiResponse('success', 201, 'Created successfully.', doc));
  });

// Validate the changed fields against the model and return the document after the update.
const updateOne = (model) =>
  catchAsync(async (req, res, next) => {
    const doc = await model
      .findByIdAndUpdate(req.params.id, req.body, {
        returnDocument: 'after',
        runValidators: true,
      })
      .select('-__v');

    if (!doc) {
      return next(new AppError('No document found with that ID', 404));
    }

    res
      .status(200)
      .json(new ApiResponse('success', 200, 'Updated successfully.', doc));
  });

// Read handlers: getOne returns one document; getAll builds a collection query.
// Resolve :id and optionally load related records requested by the controller.
const getOne = (model, populateOptions) =>
  catchAsync(async (req, res, next) => {
    // Omit Mongoose version metadata from the detail response.
    let query = model.findById(req.params.id).select('-__v');

    // Detail routes can request related documents before the query executes.
    if (populateOptions) {
      query = query.populate(populateOptions);
    }
    const doc = await query;

    if (!doc) {
      return next(new AppError('No document found with that ID', 404));
    }

    res
      .status(200)
      .json(new ApiResponse('success', 200, 'Fetched successfully.', doc));
  });

// Apply list options before executing the query and reporting the current page size.
const getAll = (model) =>
  catchAsync(async (req, res, next) => {
    // Nested review lists start with the parent tour as their filter.
    let filter = {};
    if (req.params.tourId) {
      filter = { tour: req.params.tourId };
    }
    // The top-tours alias takes precedence over client sort and limit options.
    const queryOptions = { ...req.query, ...req.topTours };
    // filtering() removes control keys from this copy; later steps still need them.
    const queryObj = { ...req.query };

    const apiFeature = new ApiFeatures(
      model.find(filter).select('-__v'),
      queryObj,
      queryOptions,
    );
    apiFeature.filtering();
    apiFeature.querySorting();
    apiFeature.fieldLimiting();
    apiFeature.pagination();

    const doc = await apiFeature.query;
    // The returned page count is available as data.length.
    return res
      .status(200)
      .json(new ApiResponse('success', 200, 'Fetched successfully.', doc));
  });

export default { deleteOne, createOne, updateOne, getOne, getAll };
