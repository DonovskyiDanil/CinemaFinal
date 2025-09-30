const db = require("../db.json");

const moviesController = {
  getAll: (req, res) => {
    res.json(db.movies);
  },

  getById: (req, res) => {
    const movie = db.movies.find(m => m.id === parseInt(req.params.id));
    if (!movie) return res.status(404).json({ message: "Movie not found" });
    res.json(movie);
  },

  create: (req, res) => {
    const newMovie = { id: Date.now(), ...req.body };
    db.movies.push(newMovie);
    res.status(201).json(newMovie);
  },

  update: (req, res) => {
    const id = parseInt(req.params.id);
    const idx = db.movies.findIndex(m => m.id === id);
    if (idx === -1) return res.status(404).json({ message: "Movie not found" });
    db.movies[idx] = { ...db.movies[idx], ...req.body };
    res.json(db.movies[idx]);
  },

  remove: (req, res) => {
    const id = parseInt(req.params.id);
    const idx = db.movies.findIndex(m => m.id === id);
    if (idx === -1) return res.status(404).json({ message: "Movie not found" });
    const deleted = db.movies.splice(idx, 1);
    res.json(deleted);
  }
};

module.exports = moviesController;
