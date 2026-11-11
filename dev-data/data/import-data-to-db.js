/* eslint-disable n/no-process-exit */
/* eslint-disable no-console */
import 'dotenv/config.js';
import mongoose from 'mongoose';

import fs from 'fs';
import TourModel from '../../models/tour.model.js';

// Open a database connection for the one-off import/delete command.
mongoose
  .connect(process.env.MONGO_DB_URL)
  .then(() => {
    console.log('Connected to MongoDB');
  })
  .catch((err) => {
    console.error('Error connecting to MongoDB:', err);
  });

const importDataToDB = async () => {
  try {
    // Load the sample tours and insert them as documents.
    const data = JSON.parse(fs.readFileSync(`dev-data/data/tours-simple.json`));

    await TourModel.create(data);
    console.log('Data Imported Successfully');
  } catch (error) {
    console.log(error);
  }
  process.exit();
};

const deleteDataFromDB = async () => {
  try {
    // Remove every tour document to reset the sample collection.
    await TourModel.deleteMany();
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
