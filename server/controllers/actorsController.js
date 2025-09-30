const db = require("../db.json");

const actorsController = {
  getAll: (req, res) => {
    res.json(db.actors);
  },
  getById: (req, res) => {
    const actor = db.actors.find(a => a.id === parseInt(req.params.id));
    if (!actor) return res.status(404).json({ message: "Actor not found" });
    res.json(actor);
  },
  create: (req, res) => {
    const newActor = { id: Date.now(), ...req.body };
    db.actors.push(newActor);
    res.status(201).json(newActor);
  },
  update: (req, res) => {
    const id = parseInt(req.params.id);
    const idx = db.actors.findIndex(a => a.id === id);
    if (idx === -1) return res.status(404).json({ message: "Actor not found" });
    db.actors[idx] = { ...db.actors[idx], ...req.body };
    res.json(db.actors[idx]);
  },
  remove: (req, res) => {
    const id = parseInt(req.params.id);
    const idx = db.actors.findIndex(a => a.id === id);
    if (idx === -1) return res.status(404).json({ message: "Actor not found" });
    const deleted = db.actors.splice(idx, 1);
    res.json(deleted);
  }
};

module.exports = actorsController;
