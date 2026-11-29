// Apply supported query-string features to a Mongoose query, one step at a time.
class ApiFeatures {
  // Keep mutable filters separate from the sort, field, and page options used later.
  constructor(query, queryObj, queryOptions) {
    this.query = query;
    this.queryObj = queryObj;
    this.queryOptions = queryOptions;
  }

  // Query-builder methods: each updates the pending query and returns this instance.
  filtering() {
    // Exclude API-control parameters so the rest can filter on document fields.
    const excludedParameters = ['sort', 'page', 'limit', 'fields'];
    excludedParameters.forEach((element) => {
      delete this.queryObj[element];
    });

    // Convert operators such as gte in the URL into MongoDB operators like $gte.
    let queryString = JSON.stringify(this.queryObj);
    queryString = queryString.replace(
      /\b(gte|gt|lte|lt)/g,
      (match) => `$${match}`,
    );

    this.query = this.query.find(JSON.parse(queryString));
    return this;
  }

  querySorting() {
    // Accept comma-separated sort fields; use descending createdAt when none are given.
    if (this.queryOptions.sort) {
      const SortBy = this.queryOptions.sort.split(',').join(' ');
      this.query = this.query.sort(SortBy);
    } else {
      this.query = this.query.sort('-createdAt');
    }
    return this;
  }

  fieldLimiting() {
    // Select only requested fields, excluding Mongoose's internal version by default.
    if (this.queryOptions.fields) {
      const fields = this.queryOptions.fields.split(',').join(' ');
      this.query = this.query.select(fields);
    } else {
      this.query = this.query.select('-__v');
    }
    return this;
  }

  pagination() {
    // Calculate the offset from a 1-based page number and apply the result limit.
    const page = this.queryOptions.page * 1 || 1;
    const limit = this.queryOptions.limit * 1 || 100;
    const skip = (page - 1) * limit;
    this.query = this.query.skip(skip).limit(limit);

    return this;
  }
}

export default ApiFeatures;
