/* eslint-disable no-console */
/* eslint-disable import/first */
/* eslint-disable n/no-process-exit */
process.on('uncaughtException', (err) => {
  console.error(`Uncaught Exception : ${err.name} ${err.message}`);
  process.exit();
});

/* eslint-disable no-console */
import mongoose from 'mongoose';

import app from './app.js';

const Port = process.env.PORT ?? 8000;

mongoose
  .connect(process.env.MONGO_DB_URL)
  .then(() => {
    console.log('Connected to MongoDB');
  })
  .catch((err) => {
    console.error(`Error connecting to MongoDB: ${err.message}`);
  });

const server = app.listen(Port, () => {
  console.log(`Server is running on port ${Port}`);
});

process.on('unhandledRejection', (err) => {
  console.error(`${err.name} ${err.message}`);
  server.close(() => process.exit(1));
});
