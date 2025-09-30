const db = require("../db.json");

const studiosController = {
  getAll: (req, res) => {
    res.json(db.studios);
  },

  getById: (req, res) => {
    const studio = db.studios.find(s => s.id === parseInt(req.params.id));
    if (!studio) return res.status(404).json({ message: "Studio not found" });
    res.json(studio);
  },

  create: (req, res) => {
    const newStudio = { id: Date.now(), ...req.body };
    db.studios.push(newStudio);
    res.status(201).json(newStudio);
  },

  update: (req, res) => {
    const id = parseInt(req.params.id);
    const idx = db.studios.findIndex(s => s.id === id);
    if (idx === -1) return res.status(404).json({ message: "Studio not found" });
    db.studios[idx] = { ...db.studios[idx], ...req.body };
    res.json(db.studios[idx]);
  },

  remove: (req, res) => {
    const id = parseInt(req.params.id);
    const idx = db.studios.findIndex(s => s.id === id);
    if (idx === -1) return res.status(404).json({ message: "Studio not found" });
    const deleted = db.studios.splice(idx, 1);
    res.json(deleted);
  }
};

module.exports = studiosController;
