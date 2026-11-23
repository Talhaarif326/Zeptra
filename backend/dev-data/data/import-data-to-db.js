/* eslint-disable n/no-process-exit */
/* eslint-disable no-console */
import 'dotenv/config.js';
import mongoose from 'mongoose';

import fs from 'fs';
import TourModel from '../../src/models/tourModel.js';
import reviewsModel from '../../src/models/reviewModel.js';
import userModel from '../../src/models/userModel.js';

// Open a database connection for the one-off import/delete command.
mongoose
  .connect(process.env.MONGO_DB_URL)
  .then(() => {
    console.log('Connected to MongoDB');
  })
  .catch((err) => {
    console.error('Error connecting to MongoDB:', err);
  });

// Seed commands: both operate on tours, reviews, and users in the configured database.
// --import reads the three fixture files and creates documents through their models.
const importDataToDB = async () => {
  try {
    // The fixture IDs link review authors and tours across these files.
    const tours = JSON.parse(fs.readFileSync(`dev-data/data/tours.json`));
    const reviews = JSON.parse(fs.readFileSync(`dev-data/data/reviews.json`));
    const users = JSON.parse(fs.readFileSync(`dev-data/data/users.json`));

    await TourModel.create(tours);
    await reviewsModel.create(reviews);
    // Skip user document validation for fixtures; save middleware still runs.
    await userModel.create(users, { validateBeforeSave: false });
    console.log('Data Imported Successfully');
  } catch (error) {
    console.log(error);
  }
  process.exit();
};

// --delete clears all three collections, including documents not loaded from fixtures.
const deleteDataFromDB = async () => {
  try {
    await TourModel.deleteMany();
    await reviewsModel.deleteMany();
    await userModel.deleteMany();
    console.log('Data Delete Successfully');
  } catch (error) {
    console.log(error);
  }

  process.exit();
};

if (process.argv[2] === '--import') {
  importDataToDB();
} else if (process.argv[2] === '--delete') {
  deleteDataFromDB();
}
