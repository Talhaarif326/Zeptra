/* eslint-disable n/no-process-exit */
/* eslint-disable no-console */
import 'dotenv/config.js';
import mongoose from 'mongoose';

import fs from 'fs';
import Tour from '../../models/tour.model.js';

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
    const data = JSON.parse(fs.readFileSync(`dev-data/data/tours-simple.json`));

    await Tour.create(data);
    console.log('Data Imported Successfully');
  } catch (error) {
    console.log(error);
  }
  process.exit();
};

const deleteDataFromDB = async () => {
  try {
    await Tour.deleteMany();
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
