var express = require("express");
var router = express.Router();

var fotoController = require("../controllers/fotoController");

router.get("/familia", function (req, res) {
    fotoController.listarFamilia(req, res);
});

router.get("/:idDestino", function (req, res) {
    fotoController.listarPorDestino(req, res);
});

module.exports = router;
