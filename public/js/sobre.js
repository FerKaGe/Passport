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
                mostrarAviso(idDestino, "Nenhuma foto cadastrada ainda.");
                return;
            }

            medirFotos(idDestino, lista);
        })
        .catch(function (erro) {
            console.log("Erro ao buscar as fotos: ", erro);
            mostrarAviso(idDestino, "Não foi possível carregar as fotos.");
        });
}

function mostrarAviso(idDestino, texto) {
    document.getElementById("div_fotos_" + idDestino).innerHTML = `
        <figure class="carrossel-quadro">
            <figcaption>${texto}</figcaption>
        </figure>
    `;
}

function medirFotos(idDestino, lista) {
    var medidas = 0;

    for (var i = 0; i < lista.length; i++) {
        medirFoto(lista[i], function () {
            medidas++;
            if (medidas == lista.length) {
                criarCarrossel(idDestino, lista);
            }
        });
    }
}

function medirFoto(foto, aoTerminar) {
    var imagem = new Image();

    imagem.onload = function () {
        foto.vertical = imagem.naturalHeight > imagem.naturalWidth;
        aoTerminar();
    };
    imagem.onerror = function () {
        foto.vertical = false;
        aoTerminar();
    };

    imagem.src = foto.caminho;
}

function montarGrupos(fotos) {
    var grupos = [];
    var grupoDeVerticais = [];

    for (var i = 0; i < fotos.length; i++) {
        if (fotos[i].vertical) {
            if (grupoDeVerticais.length == 0 || grupoDeVerticais.length == 3) {
                grupoDeVerticais = [];
                grupos.push(grupoDeVerticais);
            }
            grupoDeVerticais.push(fotos[i]);
        } else {
            grupos.push([fotos[i]]);
        }
    }

    return grupos;
}

function criarCarrossel(idDestino, lista) {
    var carrossel = {
        idDestino: idDestino,
        total: lista.length,
        grupos: montarGrupos(lista),
        atual: 0
    };
    carrosseis.push(carrossel);
    mostrarFoto(carrossel);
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
    var grupo = carrossel.grupos[carrossel.atual];
    var id = carrossel.idDestino;
    var html = "";

    for (var i = 0; i < grupo.length; i++) {
        html += `
            <figure class="carrossel-quadro">
                <img src="${grupo[i].caminho}" alt="${grupo[i].legenda}" />
                <figcaption>${grupo[i].legenda}</figcaption>
            </figure>
        `;
    }

    var primeira = 1;
    for (var j = 0; j < carrossel.atual; j++) {
        primeira = primeira + carrossel.grupos[j].length;
    }
    var ultima = primeira + grupo.length - 1;

    var contador = primeira;
    if (ultima > primeira) {
        contador = primeira + "-" + ultima;
    }

    document.getElementById("div_fotos_" + id).innerHTML = html;
    document.getElementById("span_contador_" + id).innerHTML = contador + " / " + carrossel.total;
}

function passarFoto(carrossel, passo) {
    carrossel.atual = carrossel.atual + passo;

    if (carrossel.atual >= carrossel.grupos.length) {
        carrossel.atual = 0;
    } else if (carrossel.atual < 0) {
        carrossel.atual = carrossel.grupos.length - 1;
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
