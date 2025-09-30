const express = require("express");
const router = express.Router();
const studiosController = require("../controllers/studiosController");

router.get("/", studiosController.getAll);
router.get("/:id", studiosController.getById);
router.post("/", studiosController.create);
router.put("/:id", studiosController.update);
router.delete("/:id", studiosController.remove);

module.exports = router;
