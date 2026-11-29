/* eslint-disable no-console */
/* eslint-disable import/first */
/* eslint-disable n/no-process-exit */
// Process error listeners handle failures outside the Express request/error pipeline.
// An uncaught exception is logged before exiting the process.
process.on('uncaughtException', (err) => {
  console.error(`Uncaught Exception : ${err.name} ${err.message}`);
  process.exit();
});

/* eslint-disable no-console */
import mongoose from 'mongoose';

import app from './app.js';

// Use the configured port, falling back to 8000 for local development.
const Port = process.env.PORT ?? 8000;

// Connect to MongoDB independently from starting the HTTP server.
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

// Stop accepting requests before exiting when an unhandled promise rejection occurs.
process.on('unhandledRejection', (err) => {
  console.error(`${err.name} ${err.message}`);
  server.close(() => process.exit(1));
});
