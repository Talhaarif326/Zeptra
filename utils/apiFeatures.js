class ApiFeatures {
  constructor(query, queryObj, queryOptions) {
    this.query = query;
    this.queryObj = queryObj;
    this.queryOptions = queryOptions;
  }

  filtering() {
    // 1A query filtering
    const excludedParameters = ['sort', 'page', 'limit', 'fields'];
    excludedParameters.forEach((element) => {
      delete this.queryObj[element];
    });

    // 1B advanced query filtering
    let queryString = JSON.stringify(this.queryObj);
    queryString = queryString.replace(
      /\b(gte|gt|lte|lt)/g,
      (match) => `$${match}`,
    );

    this.query = this.query.find(JSON.parse(queryString));
    return this;
  }

  querySorting() {
    if (this.queryOptions.sort) {
      const SortBy = this.queryOptions.sort.split(',').join(' ');
      this.query = this.query.sort(SortBy);
    } else {
      this.query = this.query.sort('-createdAt');
    }
    return this;
  }

  fieldLimiting() {
    if (this.queryOptions.fields) {
      const fields = this.queryOptions.fields.split(',').join(' ');
      this.query = this.query.select(fields);
    } else {
      this.query = this.query.select('-__v');
    }
    return this;
  }

  pagination() {
    const page = this.queryOptions.page * 1 || 1;
    const limit = this.queryOptions.limit * 1 || 100;
    const skip = (page - 1) * limit;
    this.query = this.query.skip(skip).limit(limit);

    return this;
  }
}

export default ApiFeatures;
