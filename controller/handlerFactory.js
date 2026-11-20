import catchAsync from '../utils/catchAsync.js';
import AppError from '../utils/appError.js';
import ApiFeatures from '../utils/apiFeatures.js';

// Handler factories bind a model when routes are built; Express calls the returned handler per request.
// Write handlers: create reads the body; update and delete select a document by :id.
// Permanently delete the document, or forward a 404 if no document matched.
const deleteOne = (model) =>
  catchAsync(async (req, res, next) => {
    // Debug the lookup by comparing the route parameters with the deletion result below.
    console.log(req.params);
    const doc = await model.findByIdAndDelete(req.params.id);
    console.log(doc);

    if (!doc) {
      return next(new AppError('No document found with that ID', 404));
    }

    // Express sends no response body for a successful 204 deletion.
    res.status(204).json({
      status: 'success',
      data: null,
    });
  });

// Route middleware prepares req.body so creation needs no resource-specific logic.
const createOne = (model) =>
  catchAsync(async (req, res, next) => {
    const doc = await model.create(req.body);
    res.status(201).json({
      status: 'success',
      data: doc,
    });
  });

// Validate the changed fields against the model and return the document after the update.
const updateOne = (model) =>
  catchAsync(async (req, res, next) => {
    const doc = await model.findByIdAndUpdate(req.params.id, req.body, {
      returnDocument: 'after',
      runValidators: true,
    });

    if (!doc) {
      return next(new AppError('No document found with that ID', 404));
    }

    res.status(200).json({
      status: 'success',
      data: doc,
    });
  });

// Read handlers: getOne returns one document; getAll builds a collection query.
// Resolve :id and optionally load related records requested by the controller.
const getOne = (model, populateOptions) =>
  catchAsync(async (req, res, next) => {
    let query = model.findById(req.params.id);

    // Detail routes can request related documents before the query executes.
    if (populateOptions) {
      query = query.populate(populateOptions);
    }
    const doc = await query;

    if (!doc) {
      return next(new AppError('No document found with that ID', 404));
    }

    res.status(200).json({
      status: 'success',
      data: doc,
    });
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
      model.find(filter),
      queryObj,
      queryOptions,
    );
    apiFeature.filtering();
    apiFeature.querySorting();
    apiFeature.fieldLimiting();
    apiFeature.pagination();

    const doc = await apiFeature.query;
    return res.status(200).json({
      status: 'success',
      result: doc.length, // Count this page, not all matches in the collection.
      data: doc,
    });
  });

export default { deleteOne, createOne, updateOne, getOne, getAll };
