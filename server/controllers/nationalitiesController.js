const db = require("../db.json");

const nationalitiesController = {
  getAll: (req, res) => {
    res.json(db.nationalities);
  },

  getById: (req, res) => {
    const nationality = db.nationalities.find(n => n.id === parseInt(req.params.id));
    if (!nationality) return res.status(404).json({ message: "Nationality not found" });
    res.json(nationality);
  },

  create: (req, res) => {
    const newNationality = { id: Date.now(), ...req.body };
    db.nationalities.push(newNationality);
    res.status(201).json(newNationality);
  },

  update: (req, res) => {
    const id = parseInt(req.params.id);
    const idx = db.nationalities.findIndex(n => n.id === id);
    if (idx === -1) return res.status(404).json({ message: "Nationality not found" });
    db.nationalities[idx] = { ...db.nationalities[idx], ...req.body };
    res.json(db.nationalities[idx]);
  },

  remove: (req, res) => {
    const id = parseInt(req.params.id);
    const idx = db.nationalities.findIndex(n => n.id === id);
    if (idx === -1) return res.status(404).json({ message: "Nationality not found" });
    const deleted = db.nationalities.splice(idx, 1);
    res.json(deleted);
  }
};

module.exports = nationalitiesController;
