var ID_ATACAMA = 1;
var fotos = [];
var fotoAtual = 0;
var temporizadorCarrossel;

function carregarSobre() {
    carregarNumeros();
    carregarMapaDeCarimbos();
    carregarFotos(ID_ATACAMA);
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
            fotos = lista;

            if (fotos.length == 0) {
                fig_legenda.innerHTML = "Nenhuma foto cadastrada ainda.";
                return;
            }

            fotoAtual = 0;
            mostrarFoto();
            iniciarTemporizador();
        })
        .catch(function (erro) {
            console.log("Erro ao buscar as fotos: ", erro);
            fig_legenda.innerHTML = "Não foi possível carregar as fotos.";
        });
}

function mostrarFoto() {
    var foto = fotos[fotoAtual];

    img_carrossel.src = foto.caminho;
    img_carrossel.alt = foto.legenda;
    fig_legenda.innerHTML = foto.legenda;
    span_contador.innerHTML = (fotoAtual + 1) + " / " + fotos.length;
}

function mudarFoto(passo) {
    if (fotos.length == 0) {
        return;
    }

    fotoAtual = fotoAtual + passo;

    if (fotoAtual >= fotos.length) {
        fotoAtual = 0;
    } else if (fotoAtual < 0) {
        fotoAtual = fotos.length - 1;
    }

    mostrarFoto();
    iniciarTemporizador();
}

function iniciarTemporizador() {
    clearInterval(temporizadorCarrossel);
    temporizadorCarrossel = setInterval(function () {
        mudarFoto(1);
    }, 5000);
}
