const express = require("express");
const router = express.Router();
const directorsController = require("../controllers/directorsController");

router.get("/", directorsController.getAll);
router.get("/:id", directorsController.getById);
router.post("/", directorsController.create);
router.put("/:id", directorsController.update);
router.delete("/:id", directorsController.remove);

module.exports = router;
