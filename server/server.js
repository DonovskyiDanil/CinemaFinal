const express = require("express");
const cors = require("cors");
const { Pool } = require("pg");


const actorsRoutes = require("./routes/actorsRoutes");
const directorsRoutes = require("./routes/directorsRoutes");
const genresRoutes = require("./routes/genresRoutes");
const moviesRoutes = require("./routes/moviesRoutes");
const nationalitiesRoutes = require("./routes/nationalitiesRoutes");
const studiosRoutes = require("./routes/studiosRoutes");


const app = express();
app.use(cors());
app.use(express.json());

require("dotenv").config();

const pool = new Pool({
  host: process.env.DB_HOST || "127.0.0.1",
  user: process.env.DB_USER || "postgres",
  password: process.env.DB_PASSWORD || "12345",
  database: process.env.DB_NAME || "cinema",
  port: process.env.DB_PORT || 5432,
});


pool
  .connect()
  .then(() => console.log("Connected to PostgreSQL"))
  .catch((err) => console.error("Database connection error:", err));


app.set("db", pool);

app.use("/api/actors", actorsRoutes);
app.use("/api/directors", directorsRoutes);
app.use("/api/genres", genresRoutes);
app.use("/api/movies", moviesRoutes);
app.use("/api/nationalities", nationalitiesRoutes);
app.use("/api/studios", studiosRoutes);


app.get("/", (req, res) => {
  res.send("🎬 Cinema API is running on port 5009");
});


const PORT = process.env.PORT || 5009;
app.listen(PORT, () => console.log(`🚀 Server running on port ${PORT}`));
