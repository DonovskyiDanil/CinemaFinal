const db = require("../db.json");

const genresController = {
  getAll: (req, res) => {
    res.json(db.genres);
  },

  getById: (req, res) => {
    const genre = db.genres.find(g => g.id === parseInt(req.params.id));
    if (!genre) return res.status(404).json({ message: "Genre not found" });
    res.json(genre);
  },

  create: (req, res) => {
    const newGenre = { id: Date.now(), ...req.body };
    db.genres.push(newGenre);
    res.status(201).json(newGenre);
  },

  update: (req, res) => {
    const id = parseInt(req.params.id);
    const idx = db.genres.findIndex(g => g.id === id);
    if (idx === -1) return res.status(404).json({ message: "Genre not found" });
    db.genres[idx] = { ...db.genres[idx], ...req.body };
    res.json(db.genres[idx]);
  },

  remove: (req, res) => {
    const id = parseInt(req.params.id);
    const idx = db.genres.findIndex(g => g.id === id);
    if (idx === -1) return res.status(404).json({ message: "Genre not found" });
    const deleted = db.genres.splice(idx, 1);
    res.json(deleted);
  }
};

module.exports = genresController;
