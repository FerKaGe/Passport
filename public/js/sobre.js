var ID_ATACAMA = 1;
var ID_MENDOZA = 2;
var ID_ESPANHA = 3;
var ID_PORTUGAL = 4;
var ID_GIBRALTAR = 5;
var ID_MOCAMBIQUE = 6;
var ID_ORLANDO = 7;
var carrosseis = [];
var temporizadorCarrossel;

function carregarSobre() {
    carregarNumeros();
    carregarMapaDeCarimbos();
    carregarFotos(ID_ATACAMA);
    carregarFotos(ID_MENDOZA);
    carregarFotos(ID_ESPANHA);
    carregarFotos(ID_PORTUGAL);
    carregarFotos(ID_GIBRALTAR);
    carregarFotos(ID_MOCAMBIQUE);
    carregarFotos(ID_ORLANDO);
    carregarFotos("familia");
    iniciarTemporizador();
}

function carregarNumeros() {
    fetch("/viagens/destinos")
        .then(function (resposta) {
            if (!resposta.ok) {
                throw "Erro " + resposta.status;
            }
            return resposta.json();
        })
        .then(function (destinos) {
            if (destinos.length == 0) {
                return;
            }

            var primeiroAno = destinos[0].ano;
            var ultimoAno = destinos[0].ano;

            for (var i = 0; i < destinos.length; i++) {
                if (destinos[i].ano < primeiroAno) {
                    primeiroAno = destinos[i].ano;
                }
                if (destinos[i].ano > ultimoAno) {
                    ultimoAno = destinos[i].ano;
                }
            }

            b_paises.innerHTML = destinos.length;
            b_primeiro_ano.innerHTML = primeiroAno;
            b_ultimo_ano.innerHTML = ultimoAno;
        })
        .catch(function (erro) {
            console.log("Erro ao buscar as viagens: ", erro);
        });
}

function carregarMapaDeCarimbos() {
    fetch("/carimbos/skins/" + sessionStorage.ID_USUARIO)
        .then(function (resposta) {
            if (!resposta.ok) {
                throw "Erro " + resposta.status;
            }
            return resposta.json();
        })
        .then(function (lista) {
            var html = "";
            var ganhos = 0;

            for (var i = 0; i < lista.length; i++) {
                var fase = buscarFase(lista[i].id);
                var imagem = "";
                if (fase != null) {
                    imagem = fase.carimbo;
                }

                if (lista[i].liberada == 1) {
                    ganhos++;
                    html += `
                        <li class="carimbo-do-mapa">
                            <img src="${imagem}" alt="" />
                            <span>${lista[i].pais}</span>
                        </li>
                    `;
                } else {
                    html += `
                        <li class="carimbo-do-mapa falta">
                            <img src="${imagem}" alt="" />
                            <span>${lista[i].pais}: falta</span>
                        </li>
                    `;
                }
            }

            ul_mapa_carimbos.innerHTML = html;
            span_carimbos_ganhos.innerHTML = ganhos + " de " + lista.length;
        })
        .catch(function (erro) {
            console.log("Erro ao buscar os carimbos: ", erro);
            span_carimbos_ganhos.innerHTML = "?";
        });
}

function carregarFotos(idDestino) {
    fetch("/fotos/" + idDestino)
        .then(function (resposta) {
            if (!resposta.ok) {
                throw "Erro " + resposta.status;
            }
            return resposta.json();
        })
        .then(function (lista) {
            if (lista.length == 0) {
                document.getElementById("fig_legenda_" + idDestino).innerHTML = "Nenhuma foto cadastrada ainda.";
                return;
            }

            var carrossel = {
                idDestino: idDestino,
                fotos: lista,
                atual: 0
            };
            carrosseis.push(carrossel);
            mostrarFoto(carrossel);
        })
        .catch(function (erro) {
            console.log("Erro ao buscar as fotos: ", erro);
            document.getElementById("fig_legenda_" + idDestino).innerHTML = "Não foi possível carregar as fotos.";
        });
}

function buscarCarrossel(idDestino) {
    for (var i = 0; i < carrosseis.length; i++) {
        if (carrosseis[i].idDestino == idDestino) {
            return carrosseis[i];
        }
    }
    return null;
}

function mostrarFoto(carrossel) {
    var foto = carrossel.fotos[carrossel.atual];
    var id = carrossel.idDestino;

    document.getElementById("img_carrossel_" + id).src = foto.caminho;
    document.getElementById("img_carrossel_" + id).alt = foto.legenda;
    document.getElementById("fig_legenda_" + id).innerHTML = foto.legenda;
    document.getElementById("span_contador_" + id).innerHTML = (carrossel.atual + 1) + " / " + carrossel.fotos.length;
}

function passarFoto(carrossel, passo) {
    carrossel.atual = carrossel.atual + passo;

    if (carrossel.atual >= carrossel.fotos.length) {
        carrossel.atual = 0;
    } else if (carrossel.atual < 0) {
        carrossel.atual = carrossel.fotos.length - 1;
    }

    mostrarFoto(carrossel);
}

function mudarFoto(idDestino, passo) {
    var carrossel = buscarCarrossel(idDestino);

    if (carrossel == null) {
        return;
    }

    passarFoto(carrossel, passo);
    iniciarTemporizador();
}

function iniciarTemporizador() {
    clearInterval(temporizadorCarrossel);
    temporizadorCarrossel = setInterval(function () {
        for (var i = 0; i < carrosseis.length; i++) {
            passarFoto(carrosseis[i], 1);
        }
    }, 5000);
}
