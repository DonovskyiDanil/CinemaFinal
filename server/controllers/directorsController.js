const db = require("../db.json");

const directorsController = {
  getAll: (req, res) => {
    res.json(db.directors);
  },

  getById: (req, res) => {
    const director = db.directors.find(d => d.id === parseInt(req.params.id));
    if (!director) return res.status(404).json({ message: "Director not found" });
    res.json(director);
  },

  create: (req, res) => {
    const newDirector = { id: Date.now(), ...req.body };
    db.directors.push(newDirector);
    res.status(201).json(newDirector);
  },

  update: (req, res) => {
    const id = parseInt(req.params.id);
    const idx = db.directors.findIndex(d => d.id === id);
    if (idx === -1) return res.status(404).json({ message: "Director not found" });
    db.directors[idx] = { ...db.directors[idx], ...req.body };
    res.json(db.directors[idx]);
  },

  remove: (req, res) => {
    const id = parseInt(req.params.id);
    const idx = db.directors.findIndex(d => d.id === id);
    if (idx === -1) return res.status(404).json({ message: "Director not found" });
    const deleted = db.directors.splice(idx, 1);
    res.json(deleted);
  }
};

module.exports = directorsController;
