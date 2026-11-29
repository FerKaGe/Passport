var fotoModel = require("../models/fotoModel");

function listarPorDestino(req, res) {
    var idDestino = Number(req.params.idDestino);

    if (isNaN(idDestino)) {
        res.status(400).send("O destino precisa ser um número");
    } else {
        fotoModel.listarPorDestino(idDestino)
            .then(function (resultado) {
                res.json(resultado);
            })
            .catch(function (erro) {
                console.log("\nHouve um erro ao listar as fotos! Erro: ", erro.sqlMessage);
                res.status(500).json(erro.sqlMessage);
            });
    }
}

function listarFamilia(req, res) {
    fotoModel.listarFamilia()
        .then(function (resultado) {
            res.json(resultado);
        })
        .catch(function (erro) {
            console.log("\nHouve um erro ao listar as fotos da família! Erro: ", erro.sqlMessage);
            res.status(500).json(erro.sqlMessage);
        });
}

module.exports = {
    listarPorDestino,
    listarFamilia
};
