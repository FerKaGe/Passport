DROP DATABASE IF EXISTS passport;
CREATE DATABASE passport;
USE passport;

CREATE TABLE tipo_viagem (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(20) NOT NULL,
    descricao VARCHAR(120)
);

CREATE TABLE destino (
    id INT PRIMARY KEY AUTO_INCREMENT,
    pais VARCHAR(45) NOT NULL,
    cidades VARCHAR(120),
    inicio_viagem DATE,
    fim_viagem DATE,
    melhor_epoca VARCHAR(60),
    moeda CHAR(3),
    cotacao_real DECIMAL(12,6),
    cor_fundo CHAR(7),
    cor_botao CHAR(7),
    fonte VARCHAR(30)
);

CREATE TABLE usuario (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(50),
    email VARCHAR(50) UNIQUE,
    senha VARCHAR(50),
    fk_tipo_viagem INT,
    fk_skin INT,
    FOREIGN KEY (fk_tipo_viagem) REFERENCES tipo_viagem(id),
    FOREIGN KEY (fk_skin) REFERENCES destino(id)
);

CREATE TABLE custo (
    id INT PRIMARY KEY AUTO_INCREMENT,
    fk_destino INT NOT NULL,
    fk_tipo_viagem INT NOT NULL,
    valor_voo DECIMAL(10,2),
    valor_diaria DECIMAL(10,2),
    FOREIGN KEY (fk_destino) REFERENCES destino(id),
    FOREIGN KEY (fk_tipo_viagem) REFERENCES tipo_viagem(id),
    UNIQUE (fk_destino, fk_tipo_viagem)
);

CREATE TABLE carimbo (
    fk_usuario INT,
    fk_destino INT,
    data_conquista DATETIME DEFAULT CURRENT_TIMESTAMP,
    pontuacao INT,
    PRIMARY KEY (fk_usuario, fk_destino),
    FOREIGN KEY (fk_usuario) REFERENCES usuario(id),
    FOREIGN KEY (fk_destino) REFERENCES destino(id)
);

CREATE TABLE foto (
    id INT PRIMARY KEY AUTO_INCREMENT,
    fk_destino INT,
    caminho VARCHAR(120) NOT NULL,
    legenda VARCHAR(80),
    FOREIGN KEY (fk_destino) REFERENCES destino(id)
);

INSERT INTO tipo_viagem (nome, descricao) VALUES
    ('Aventura', 'Passeios, trilhas e experiências'),
    ('Low cost', 'O mais barato possível'),
    ('Exclusiva', 'Conforto e bons hotéis');

INSERT INTO destino (pais, cidades, inicio_viagem, fim_viagem, melhor_epoca, moeda, cotacao_real, cor_fundo, cor_botao, fonte) VALUES
    ('Chile',          'Atacama',                               '2016-11-01', '2017-02-28', 'Março a maio e setembro a novembro', 'CLP', 0.005800, '#2B1A12', '#E76F51', 'Jersey 20'),
    ('Argentina',      'Mendoza',                               '2023-12-01', '2024-01-31', 'Março e abril (vindima)',            'ARS', 0.005500, '#2A0C1B', '#74ACDF', 'Jersey 15'),
    ('Espanha',        'Madrid, Sevilha, Utrera, Cádiz, Ronda', '2024-06-01', '2024-07-31', 'Abril a junho e setembro a outubro', 'EUR', 6.200000, '#2A0A0A', '#F1BF00', 'Silkscreen'),
    ('Portugal',       'Lisboa, Algarve, Portimão',             '2024-07-01', '2024-07-31', 'Abril a outubro',                    'EUR', 6.200000, '#0A1F3D', '#6FB1E8', 'Jersey 10'),
    ('Gibraltar',      'Gibraltar',                             '2024-07-01', '2024-08-31', 'Maio a setembro',                    'GBP', 7.200000, '#1C1F26', '#F25C5C', 'Handjet'),
    ('Moçambique',     'Maputo, Ponta do Ouro',                 '2024-08-01', '2024-10-31', 'Maio a novembro',                    'MZN', 0.085000, '#06282B', '#1CC5B7', 'Pixelify Sans'),
    ('Estados Unidos', 'Orlando',                               '2026-09-01', '2026-09-30', 'Março a maio e setembro a novembro', 'USD', 5.400000, '#120B3A', '#FF7AB6', 'Jersey 25');

INSERT INTO custo (fk_destino, fk_tipo_viagem, valor_voo, valor_diaria) VALUES
    (1, 1,  2600.00,  520.00), (1, 2,  1900.00,  230.00), (1, 3,  6800.00, 1600.00),
    (2, 1,  2100.00,  380.00), (2, 2,  1400.00,  170.00), (2, 3,  5200.00, 1100.00),
    (3, 1,  5200.00,  560.00), (3, 2,  3900.00,  290.00), (3, 3, 14500.00, 1900.00),
    (4, 1,  4900.00,  520.00), (4, 2,  3600.00,  270.00), (4, 3, 13800.00, 1800.00),
    (5, 1,  5600.00,  690.00), (5, 2,  4300.00,  380.00), (5, 3, 15200.00, 2300.00),
    (6, 1,  7300.00,  480.00), (6, 2,  5800.00,  240.00), (6, 3, 18900.00, 1700.00),
    (7, 1,  4700.00,  760.00), (7, 2,  3400.00,  390.00), (7, 3, 12900.00, 2500.00);

INSERT INTO foto (fk_destino, caminho, legenda) VALUES
    (1, '/assets/img/viagens/chile/embarque-em-guarulhos.webp', 'Embarque no aeroporto de Guarulhos'),
    (1, '/assets/img/viagens/chile/lagoa-e-vulcoes.webp', 'Lagoa e vulcões no altiplano, Atacama, 2017'),
    (1, '/assets/img/viagens/chile/lagoa-com-a-turma.webp', 'Parada na lagoa com a turma, Atacama, 2017'),
    (1, '/assets/img/viagens/chile/subida-do-vulcao.webp', 'Subida do vulcão, Atacama, 2017'),
    (1, '/assets/img/viagens/chile/entre-as-nuvens.webp', 'Entre as nuvens no vulcão, Atacama, 2017'),
    (1, '/assets/img/viagens/chile/montanhas-nevadas.webp', 'Vista do alto do vulcão, Atacama, 2017'),
    (1, '/assets/img/viagens/chile/turma-no-cume.webp', 'A turma no cume nevado, Atacama, 2017'),
    (1, '/assets/img/viagens/chile/anjos-na-neve.webp', 'Anjos na neve, Atacama, 2017'),
    (1, '/assets/img/viagens/chile/anjos-na-tela-da-camera.webp', 'Anjos na neve, na tela da câmera, Atacama, 2017'),
    (1, '/assets/img/viagens/chile/selfie-no-frio.webp', 'Selfie no frio da montanha, Atacama, 2017'),
    (1, '/assets/img/viagens/chile/silhueta-no-morro.webp', 'Pausa no alto do morro, Atacama, 2017'),
    (1, '/assets/img/viagens/chile/pedal-com-os-primos.webp', 'Pedal com os primos, Atacama, 2017'),
    (1, '/assets/img/viagens/chile/pausa-no-tunel.webp', 'Pausa no túnel, Atacama, 2017'),
    (1, '/assets/img/viagens/chile/tunel-no-deserto.webp', 'Túnel no deserto, Atacama, 2017'),
    (1, '/assets/img/viagens/chile/mirante-de-bicicleta.webp', 'De bicicleta no mirante, Atacama, 2017'),
    (1, '/assets/img/viagens/chile/vista-do-mirante.webp', 'Vista do mirante, Atacama, 2017'),
    (1, '/assets/img/viagens/chile/panorama-do-vale.webp', 'Panorama do vale, Atacama, 2017'),
    (1, '/assets/img/viagens/chile/rochas-vermelhas.webp', 'Rochas vermelhas do deserto, Atacama, 2017'),
    (1, '/assets/img/viagens/chile/jantar-com-os-primos.webp', 'Jantar com os primos, Atacama, 2017'),
    (2, '/assets/img/viagens/argentina/vista-da-cidade.webp', 'Vista do alto da cidade, Mendoza, 2024'),
    (2, '/assets/img/viagens/argentina/ao-volante.webp', 'Ao volante do carro alugado, Mendoza, 2024'),
    (2, '/assets/img/viagens/argentina/vinhedo-e-andes.webp', 'Vinhedo com os Andes nevados, Mendoza, 2024'),
    (2, '/assets/img/viagens/argentina/vinhedo-sob-as-nuvens.webp', 'Vinhedo sob as nuvens, Mendoza, 2024'),
    (2, '/assets/img/viagens/argentina/jardim-da-vinicola.webp', 'Jardim de uma vinícola, Mendoza, 2024'),
    (2, '/assets/img/viagens/argentina/sombra-da-oliveira.webp', 'À sombra de uma oliveira, Mendoza, 2024'),
    (2, '/assets/img/viagens/argentina/almoco-com-vinho.webp', 'Almoço com vinho, Mendoza, 2024'),
    (2, '/assets/img/viagens/argentina/mirante-nas-montanhas.webp', 'No mirante entre as montanhas, Mendoza, 2024'),
    (2, '/assets/img/viagens/argentina/selfie-na-montanha.webp', 'Eu e a Katherine na montanha, Mendoza, 2024'),
    (2, '/assets/img/viagens/argentina/estrada-dos-andes.webp', 'Na estrada para os Andes, Mendoza, 2024'),
    (2, '/assets/img/viagens/argentina/estacao-polvaredas.webp', 'Estação Polvaredas, Mendoza, 2024'),
    (2, '/assets/img/viagens/argentina/vagao-antigo.webp', 'Subindo num vagão antigo, Mendoza, 2024'),
    (2, '/assets/img/viagens/argentina/noite-no-restaurante.webp', 'Noite num restaurante, Mendoza, 2024'),
    (7, '/assets/img/viagens/orlando/a-caminho-de-orlando.webp', 'A caminho de Orlando, 2026'),
    (7, '/assets/img/viagens/orlando/castelo-da-disney.webp', 'Eu e a Katherine no castelo da Disney, Orlando, 2026'),
    (7, '/assets/img/viagens/orlando/pavilhao-do-japao.webp', 'Eu e a Katherine no pavilhão do Japão, EPCOT, 2026'),
    (7, '/assets/img/viagens/orlando/passeio-no-parque.webp', 'Eu e a Katherine num passeio no parque, Orlando, 2026'),
    (7, '/assets/img/viagens/orlando/globo-da-universal.webp', 'No globo da Universal, Orlando, 2026'),
    (7, '/assets/img/viagens/orlando/turma-no-globo.webp', 'A turma no globo da Universal, Orlando, 2026'),
    (7, '/assets/img/viagens/orlando/tubarao-da-universal.webp', 'Com o tubarão da Universal, Orlando, 2026'),
    (7, '/assets/img/viagens/orlando/banco-gringotes.webp', 'Banco Gringotes, Universal, Orlando, 2026'),
    (7, '/assets/img/viagens/orlando/beco-diagonal.webp', 'Beco Diagonal, Universal, Orlando, 2026'),
    (7, '/assets/img/viagens/orlando/hogsmeade.webp', 'Em Hogsmeade, Universal, Orlando, 2026'),
    (7, '/assets/img/viagens/orlando/turma-na-montanha-russa.webp', 'Com a turma perto da montanha-russa, Orlando, 2026'),
    (7, '/assets/img/viagens/orlando/capas-de-chuva.webp', 'Capas de chuva no parque, Orlando, 2026'),
    (7, '/assets/img/viagens/orlando/selfie-no-parque.webp', 'Selfie no parque, Orlando, 2026'),
    (7, '/assets/img/viagens/orlando/millennium-falcon.webp', 'Na frente da Millennium Falcon, Disney, Orlando, 2026'),
    (7, '/assets/img/viagens/orlando/stormtroopers.webp', 'Stormtroopers no brinquedo de Star Wars, Disney, Orlando, 2026'),
    (NULL, '/assets/img/familia/eu-e-a-katherine.webp', 'Eu e a Katherine'),
    (NULL, '/assets/img/familia/katherine-na-festa.webp', 'Eu e a Katherine numa festa'),
    (NULL, '/assets/img/familia/eu-e-o-george.webp', 'Eu e o George'),
    (NULL, '/assets/img/familia/george-em-casa.webp', 'Eu e o George em casa'),
    (5, '/assets/img/viagens/gibraltar/portao-da-cidade.webp', 'Portão antigo com a cabine vermelha, Gibraltar, 2024'),
    (5, '/assets/img/viagens/gibraltar/muralhas.webp', 'Muralhas ao pé do Rochedo, Gibraltar, 2024'),
    (5, '/assets/img/viagens/gibraltar/vista-do-porto.webp', 'Vista do porto e da cidade, Gibraltar, 2024'),
    (5, '/assets/img/viagens/gibraltar/navios-na-baia.webp', 'Navios na baía, Gibraltar, 2024'),
    (5, '/assets/img/viagens/gibraltar/subida-do-rochedo.webp', 'Subida do Rochedo, Gibraltar, 2024'),
    (5, '/assets/img/viagens/gibraltar/macaco-na-grade.webp', 'Macaco na grade, Gibraltar, 2024'),
    (5, '/assets/img/viagens/gibraltar/encontro-com-os-macacos.webp', 'Encontro com os macacos, Gibraltar, 2024'),
    (5, '/assets/img/viagens/gibraltar/mirante-com-binoculo.webp', 'Mirante com binóculo, Gibraltar, 2024'),
    (5, '/assets/img/viagens/gibraltar/o-rochedo.webp', 'O Rochedo visto de cima, Gibraltar, 2024'),
    (5, '/assets/img/viagens/gibraltar/macaco-no-canhao.webp', 'Macaco no canhão, Gibraltar, 2024'),
    (5, '/assets/img/viagens/gibraltar/eu-o-canhao-e-o-macaco.webp', 'Eu, o canhão e o macaco, Gibraltar, 2024'),
    (5, '/assets/img/viagens/gibraltar/pose-de-forca.webp', 'Pose de força no Rochedo, Gibraltar, 2024'),
    (4, '/assets/img/viagens/portugal/rua-augusta.webp', 'Rua Augusta, Lisboa, 2024'),
    (4, '/assets/img/viagens/portugal/praca-do-comercio.webp', 'Praça do Comércio, Lisboa, 2024'),
    (4, '/assets/img/viagens/portugal/parque-eduardo-vii.webp', 'Parque Eduardo VII, Lisboa, 2024'),
    (4, '/assets/img/viagens/portugal/pavilhao-carlos-lopes.webp', 'Pavilhão Carlos Lopes, Lisboa, 2024'),
    (4, '/assets/img/viagens/portugal/torre-de-belem.webp', 'Com a família na Torre de Belém, Lisboa, 2024'),
    (4, '/assets/img/viagens/portugal/marina-nublada.webp', 'Marina num dia nublado, Lisboa, 2024'),
    (4, '/assets/img/viagens/portugal/caracois.webp', 'Caracóis, um prato típico português, 2024'),
    (4, '/assets/img/viagens/portugal/castelo-de-obidos.webp', 'Castelo de Óbidos, 2024'),
    (4, '/assets/img/viagens/portugal/nas-muralhas.webp', 'Nas muralhas de Óbidos, 2024'),
    (4, '/assets/img/viagens/portugal/ruas-de-obidos.webp', 'Ruas de pedra de Óbidos, 2024'),
    (4, '/assets/img/viagens/portugal/feira-medieval.webp', 'Feira medieval de Óbidos, 2024'),
    (4, '/assets/img/viagens/portugal/mirante-da-nazare.webp', 'Mirante do Sítio, Nazaré, 2024'),
    (4, '/assets/img/viagens/portugal/familia-no-mirante.webp', 'Com a família no mirante, Nazaré, 2024'),
    (4, '/assets/img/viagens/portugal/mar-da-nazare.webp', 'O mar da Nazaré, 2024'),
    (4, '/assets/img/viagens/portugal/forte-da-nazare.webp', 'Forte de São Miguel Arcanjo, Nazaré, 2024'),
    (4, '/assets/img/viagens/portugal/estatua-do-surfista.webp', 'Selfie com a estátua do surfista, Nazaré, 2024'),
    (4, '/assets/img/viagens/portugal/praia-com-falesias.webp', 'Praia com falésias, Algarve, 2024'),
    (4, '/assets/img/viagens/portugal/familia-na-marina.webp', 'Com a família na marina, Algarve, 2024'),
    (4, '/assets/img/viagens/portugal/peixe-grelhado.webp', 'Peixe grelhado com pão, Algarve, 2024'),
    (3, '/assets/img/viagens/espanha/madrid-gran-via.webp', 'Gran Vía, Madrid, 2024'),
    (3, '/assets/img/viagens/espanha/palacio-real.webp', 'No Palácio Real, Madrid, 2024'),
    (3, '/assets/img/viagens/espanha/sala-de-jantar.webp', 'Sala de jantar do Palácio Real, Madrid, 2024'),
    (3, '/assets/img/viagens/espanha/parque-warner.webp', 'Parque Warner, Madrid, 2024'),
    (3, '/assets/img/viagens/espanha/montanha-russa.webp', 'Na montanha-russa do Parque Warner, Madrid, 2024'),
    (3, '/assets/img/viagens/espanha/aqueduto-de-segovia.webp', 'Aqueduto romano, Segóvia, 2024'),
    (3, '/assets/img/viagens/espanha/aqueduto-visto-de-cima.webp', 'O aqueduto visto de cima, Segóvia, 2024'),
    (3, '/assets/img/viagens/espanha/catedral-de-segovia.webp', 'Catedral de Segóvia, 2024'),
    (3, '/assets/img/viagens/espanha/sala-do-trono.webp', 'Sala do trono do Alcázar, Segóvia, 2024'),
    (3, '/assets/img/viagens/espanha/cochinillo.webp', 'Cochinillo assado, Segóvia, 2024'),
    (3, '/assets/img/viagens/espanha/catedral-de-toledo.webp', 'Catedral de Toledo, 2024'),
    (3, '/assets/img/viagens/espanha/vista-de-toledo.webp', 'Vista do alto das muralhas, Toledo, 2024'),
    (3, '/assets/img/viagens/espanha/pose-em-toledo.webp', 'Pose de força nas muralhas, Toledo, 2024'),
    (3, '/assets/img/viagens/espanha/patio-das-donzelas.webp', 'Pátio das Donzelas, Real Alcázar, Sevilha, 2024'),
    (3, '/assets/img/viagens/espanha/porta-do-alcazar.webp', 'Nas portas do Real Alcázar, Sevilha, 2024'),
    (3, '/assets/img/viagens/espanha/banhos-de-dona-maria.webp', 'Banhos de Dona Maria de Padilla, Sevilha, 2024'),
    (3, '/assets/img/viagens/espanha/galeria-do-grutesco.webp', 'Galeria do Grutesco, Sevilha, 2024'),
    (3, '/assets/img/viagens/espanha/jardins-do-alcazar.webp', 'Jardins do Real Alcázar, Sevilha, 2024'),
    (3, '/assets/img/viagens/espanha/casamento-da-prima.webp', 'Casamento da minha prima, Utrera, 2024'),
    (3, '/assets/img/viagens/espanha/familia-no-casamento.webp', 'A família reunida no casamento, Utrera, 2024'),
    (3, '/assets/img/viagens/espanha/mesa-do-casamento.webp', 'Presunto e queijos na mesa do casamento, Utrera, 2024'),
    (3, '/assets/img/viagens/espanha/monumento-de-cadiz.webp', 'Monumento na Praça da Espanha, Cádis, 2024'),
    (3, '/assets/img/viagens/espanha/muralha-de-cadiz.webp', 'Mar e muralha, Cádis, 2024'),
    (3, '/assets/img/viagens/espanha/catedral-de-cadiz.webp', 'Catedral de Cádis, 2024'),
    (3, '/assets/img/viagens/espanha/tapas-e-cerveja.webp', 'Tapas e cerveja, Espanha, 2024'),
    (6, '/assets/img/viagens/mocambique/almoco-com-professores.webp', 'Almoço com professores, Maputo, 2024'),
    (6, '/assets/img/viagens/mocambique/boas-vindas.webp', 'Recebido pelo professor, Maputo, 2024'),
    (6, '/assets/img/viagens/mocambique/camarao-e-lula.webp', 'Camarão e lula grelhados, Maputo, 2024'),
    (6, '/assets/img/viagens/mocambique/universidade-pedagogica.webp', 'Universidade Pedagógica, Maputo, 2024'),
    (6, '/assets/img/viagens/mocambique/comeco-da-palestra.webp', 'Começo da palestra sobre disciplina, Maputo, 2024'),
    (6, '/assets/img/viagens/mocambique/palestra.webp', 'Palestra para os alunos da escola técnica, Maputo, 2024'),
    (6, '/assets/img/viagens/mocambique/plateia.webp', 'A plateia da palestra, Maputo, 2024'),
    (6, '/assets/img/viagens/mocambique/certificado.webp', 'Recebendo o certificado da palestra, Maputo, 2024'),
    (6, '/assets/img/viagens/mocambique/agradecimento.webp', 'Agradecimento depois da palestra, Maputo, 2024'),
    (6, '/assets/img/viagens/mocambique/foto-com-os-alunos.webp', 'Foto com os alunos, Maputo, 2024'),
    (6, '/assets/img/viagens/mocambique/selfie-com-colegas.webp', 'Selfie com os colegas, Maputo, 2024');

INSERT INTO foto (fk_destino, caminho, legenda) VALUES
    (NULL, '/assets/img/viagens/chile/jantar-com-os-primos.webp', 'Jantar com os primos, Atacama, 2017'),
    (NULL, '/assets/img/viagens/chile/pedal-com-os-primos.webp', 'Pedal com os primos, Atacama, 2017'),
    (NULL, '/assets/img/viagens/argentina/selfie-na-montanha.webp', 'Eu e a Katherine na montanha, Mendoza, 2024'),
    (NULL, '/assets/img/viagens/espanha/casamento-da-prima.webp', 'Casamento da minha prima, Utrera, 2024'),
    (NULL, '/assets/img/viagens/espanha/familia-no-casamento.webp', 'A família reunida no casamento, Utrera, 2024'),
    (NULL, '/assets/img/viagens/portugal/familia-no-mirante.webp', 'Com a família no mirante, Nazaré, 2024'),
    (NULL, '/assets/img/viagens/portugal/familia-na-marina.webp', 'Com a família na marina, Algarve, 2024'),
    (NULL, '/assets/img/viagens/orlando/castelo-da-disney.webp', 'Eu e a Katherine no castelo da Disney, Orlando, 2026'),
    (NULL, '/assets/img/viagens/orlando/pavilhao-do-japao.webp', 'Eu e a Katherine no pavilhão do Japão, EPCOT, 2026'),
    (NULL, '/assets/img/viagens/orlando/passeio-no-parque.webp', 'Eu e a Katherine num passeio no parque, Orlando, 2026');

SELECT
    (SELECT COUNT(*) FROM tipo_viagem) AS tipos,
    (SELECT COUNT(*) FROM destino)     AS destinos,
    (SELECT COUNT(*) FROM custo)       AS custos,
    (SELECT COUNT(*) FROM usuario)     AS usuarios,
    (SELECT COUNT(*) FROM carimbo)     AS carimbos,
    (SELECT COUNT(*) FROM foto)        AS fotos;
