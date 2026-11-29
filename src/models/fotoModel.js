var database = require("../database/config");

function listarPorDestino(idDestino) {
    var instrucaoSql = `
        SELECT f.id, f.caminho, f.legenda, d.pais, d.cidades
        FROM foto AS f
        JOIN destino AS d ON f.fk_destino = d.id
        WHERE f.fk_destino = ?
        ORDER BY f.id;
    `;
    console.log("Executando a instrução SQL: \n" + instrucaoSql + "\nCom o destino: " + idDestino);
    return database.executar(instrucaoSql, [idDestino]);
}

module.exports = {
    listarPorDestino
};
