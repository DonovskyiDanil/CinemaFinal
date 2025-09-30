const express = require("express");
const router = express.Router();
const genresController = require("../controllers/genresController");

router.get("/", genresController.getAll);
router.get("/:id", genresController.getById);
router.post("/", genresController.create);
router.put("/:id", genresController.update);
router.delete("/:id", genresController.remove);

module.exports = router;
