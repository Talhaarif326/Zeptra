import express from "express";
import "dotenv/config";
import tourRouter from "./routes/tour.routes.js";
import userRouter from "./routes/user.routes.js";

export const app = express();

app.use(express.json());
app.use("/api/v1/tours", tourRouter);
app.use("/api/v1/users", userRouter);
