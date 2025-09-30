const express = require("express");
const router = express.Router();
const nationalitiesController = require("../controllers/nationalitiesController");

router.get("/", nationalitiesController.getAll);
router.get("/:id", nationalitiesController.getById);
router.post("/", nationalitiesController.create);
router.put("/:id", nationalitiesController.update);
router.delete("/:id", nationalitiesController.remove);

module.exports = router;
