const express = require("express");
const logger = require("./middleware/logger");
const morgan = require("morgan");
const cors = require("cors");

const bookRoutes = require("./routes/bookRoutes");

const app = express();

app.use(express.json());
app.use(logger);
app.use(morgan("dev"));
app.use(cors());

app.get("/", (req, res) => {
    res.json({
        message: "Day 9 Express API is running well"
    });
});

app.use("/api/books", bookRoutes);

module.exports = app;