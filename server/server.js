const express = require("express");
const cors = require("cors");


const actorsRoutes = require("./routes/actorsRoutes");
const directorsRoutes = require("./routes/directorsRoutes");
const genresRoutes = require("./routes/genresRoutes");
const moviesRoutes = require("./routes/moviesRoutes");
const nationalitiesRoutes = require("./routes/nationalitiesRoutes");
const studiosRoutes = require("./routes/studiosRoutes");

const app = express();


app.use(cors());
app.use(express.json());


app.use("/api/actors", actorsRoutes);
app.use("/api/directors", directorsRoutes);
app.use("/api/genres", genresRoutes);
app.use("/api/movies", moviesRoutes);
app.use("/api/nationalities", nationalitiesRoutes);
app.use("/api/studios", studiosRoutes);

const PORT = 5009;
app.listen(PORT, () => console.log(`Server running on port ${PORT}`));
