/* eslint-disable no-console */
import mongoose from "mongoose";
import app from "./app.js";

const Port = process.env.PORT ?? 8000;

mongoose
  .connect(process.env.MONGO_DB_URL)
  .then(() => {
    console.log("Connected to MongoDB");
  })
  .catch((err) => {
    console.error("Error connecting to MongoDB:", err);
  });

app.listen(Port, () => {
  console.log(`Server is running on port ${Port}`);
});
