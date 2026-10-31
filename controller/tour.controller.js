import fs from "fs";

const tours = JSON.parse(
  fs.readFileSync(`./dev-data/data/tours-simple.json`, "utf-8"),
);

const checkID = (req, res, next, value) => {
  const id = Number(value);
  if (id < 1 || id > tours.length) {
    return res.status(404).json({
      status: "error",
      message: "Invalid ID",
    });
  }
  next();
};

const checkData = (req, res, next) => {
  const { name, duration, maxGroupSize, difficulty, price } = req.body;
  if (!name || !duration || !maxGroupSize || !difficulty || !price) {
    return res.status(400).json({
      status: "error",
      message: "Missing required fields",
    });
  }
  next();
};

const getAllTours = (req, res) => {
  res.status(200).json({
    status: "success",
    result: tours.length,
    data: tours,
  });
};

const getTourById = (req, res) => {
  const id = Number(req.params.id);
  const tour = tours.find((t) => t.id === id);

  if (!tour) {
    return res.status(404).json({
      status: "error",
      message: "Tour not found",
    });
  }

  res.status(200).json({
    status: "success",
    data: tour,
  });
};

const createTour = (req, res) => {
  const id = tours[tours.length - 1].id + 1;
  const newTour = { id, ...req.body };

  tours.push(newTour);
  fs.writeFile(
    `./dev-data/data/tours-simple.json`,
    JSON.stringify(tours),
    (err) => {
      if (err) {
        res.status(500).json({
          status: "error",
          message: "Failed to write file",
        });
      }
    },
  );
  res.status(201).json({
    status: "success",
    data: newTour,
  });
};

const updateTour = (req, res) => {
  const id = Number(req.params.id);
  const tour = tours.find((t) => t.id === id);

  if (!tour) {
    return res.status(404).json({
      status: "error",
      message: "Tour not found",
    });
  }

  Object.assign(tour, req.body);
  fs.writeFile(
    `./dev-data/data/tours-simple.json`,
    JSON.stringify(tours),
    (err) => {
      if (err) {
        res.status(500).json({
          status: "error",
          message: "Failed to write file",
        });
      }
    },
  );
  res.status(200).json({
    status: "success",
    data: tour,
  });
};

const deleteTour = (req, res) => {
  const id = Number(req.params.id);
  const tour = tours.find((t) => t.id === id);

  if (!tour) {
    return res.status(404).json({
      status: "error",
      message: "Tour not found",
    });
  }

  tours.splice(tours.indexOf(tour), 1);
  fs.writeFile(
    `./dev-data/data/tours-simple.json`,
    JSON.stringify(tours),
    (err) => {
      if (err) {
        res.status(500).json({
          status: "error",
          message: "Failed to write file",
        });
      }
    },
  );
  res.status(200).json({
    status: "success",
    data: tour,
  });
};

export default {
  getAllTours,
  getTourById,
  createTour,
  updateTour,
  deleteTour,
  checkID,
  checkData,
};
