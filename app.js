import express from "express";
import "dotenv/config";
import fs from "fs";

const app = express();
const Port = process.env.PORT ?? 8000;

app.use(express.json());

const tours = JSON.parse(
  fs.readFileSync(`./dev-data/data/tours-simple.json`, "utf-8"),
);

const getAllTours = (req, res) => {
  res.status(200).json({
    status: "success",
    result: tours.length,
    data: tours,
  });
};

const getTourById = (req, res) => (req, res) => {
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
  const newTour = Object.assign({ id }, req.body);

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

const updateTour = (req, res) => (req, res) => {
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

app.route("/api/v1/tours").get(getAllTours).post(createTour);

app
  .route("/api/v1/tours/:id")
  .get(getTourById)
  .patch(updateTour)
  .delete(deleteTour);

app.listen(Port, () => {
  console.log(`Server is running on port ${Port}`);
});
