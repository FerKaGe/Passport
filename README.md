<p align="center">
  <img src="./docs/readme/banner.png" width="100%" alt="Passport: carimbe o mundo. 7 países, 3 continentes e quanto custaria fazer a sua viagem"/>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Projeto%20Individual-SPTech%202026.2-E0B04A?style=for-the-badge&labelColor=0B132B" alt="Projeto Individual SPTech 2026.2"/>
  <img src="https://img.shields.io/badge/destinos-7-F8F4E8?style=for-the-badge&labelColor=0B132B" alt="7 destinos"/>
  <img src="https://img.shields.io/badge/carimbos-7-E76F51?style=for-the-badge&labelColor=0B132B" alt="7 carimbos"/>
  <img src="https://img.shields.io/badge/skins-8-1CC5B7?style=for-the-badge&labelColor=0B132B" alt="8 skins"/>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/HTML5-0B132B?style=flat-square&logo=html5&logoColor=E0B04A" alt="HTML5"/>
  <img src="https://img.shields.io/badge/CSS3-0B132B?style=flat-square&logo=css&logoColor=E0B04A" alt="CSS3"/>
  <img src="https://img.shields.io/badge/JavaScript-0B132B?style=flat-square&logo=javascript&logoColor=E0B04A" alt="JavaScript"/>
  <img src="https://img.shields.io/badge/Node.js-0B132B?style=flat-square&logo=nodedotjs&logoColor=E0B04A" alt="Node.js"/>
  <img src="https://img.shields.io/badge/Express-0B132B?style=flat-square&logo=express&logoColor=E0B04A" alt="Express"/>
  <img src="https://img.shields.io/badge/MySQL-0B132B?style=flat-square&logo=mysql&logoColor=E0B04A" alt="MySQL"/>
  <img src="https://img.shields.io/badge/Chart.js-0B132B?style=flat-square&logo=chartdotjs&logoColor=E0B04A" alt="Chart.js"/>
  <img src="https://img.shields.io/badge/Lubuntu-0B132B?style=flat-square&logo=lubuntu&logoColor=E0B04A" alt="Lubuntu"/>
</p>

<p align="center">
  <a href="#-sobre"><b>Sobre</b></a> ·
  <a href="#-o-jogo-do-passaporte"><b>Jogo</b></a> ·
  <a href="#%EF%B8%8F-telas"><b>Telas</b></a> ·
  <a href="#-funcionalidades"><b>Funcionalidades</b></a> ·
  <a href="#-skins"><b>Skins</b></a> ·
  <a href="#%EF%B8%8F-arquitetura"><b>Arquitetura</b></a> ·
  <a href="#-como-executar"><b>Como executar</b></a>
</p>

---

## 🛂 Sobre

O **Passport** é um site pessoal sobre os países que eu já conheci. Quem visita conhece cada viagem e descobre **quanto custaria fazer a mesma viagem hoje, saindo de São Paulo**, no estilo que preferir: **aventura**, **low cost** ou **exclusiva**.

Para deixar a visita mais divertida, o site tem o **Jogo do Passaporte**: uma corrida em pixel art em que o corgi viajante pula obstáculos de cada destino. Cada destino vencido carimba o passaporte e libera uma **skin** que muda as cores e a fonte do site.

> Projeto Individual do 1º semestre da SPTech (2026.2). Só a página inicial é pública; o resto do site aparece para quem cria uma conta.

---

## 🏃 O Jogo do Passaporte

<p align="center">
  <img src="./docs/readme/jogo.gif" width="720" alt="O corgi viajante correndo no deserto do Atacama, pulando cactos, ganhando o carimbo do Chile e seguindo para Mendoza"/>
</p>

A mecânica é a do dinossauro do Chrome: **Espaço**, **seta para cima** ou **clique** para pular. A cada destino o cenário muda, os obstáculos mudam e a corrida fica mais rápida. Ao pular todos os obstáculos de um destino, o passaporte ganha um carimbo, que fica salvo no banco.

| | Destino | Obstáculos | Para carimbar | Travessia |
|:-:|---|---|:-:|:-:|
| <img src="./public/jogo/img/carimbos/atacama.png" width="40"/> | **Atacama**, Chile | cacto e pedra vulcânica | 5 | 1,8 s |
| <img src="./public/jogo/img/carimbos/mendoza.png" width="40"/> | **Mendoza**, Argentina | barril de vinho e cacho de uvas | 5 | 1,65 s |
| <img src="./public/jogo/img/carimbos/espanha.png" width="40"/> | **Espanha** | touro e oliveira | 6 | 1,5 s |
| <img src="./public/jogo/img/carimbos/portugal.png" width="40"/> | **Portugal** | azulejo e sardinha | 6 | 1,4 s |
| <img src="./public/jogo/img/carimbos/gibraltar.png" width="40"/> | **Gibraltar** | macaco do Rochedo e cabine telefônica | 7 | 1,3 s |
| <img src="./public/jogo/img/carimbos/mocambique.png" width="40"/> | **Moçambique** | coqueiro e caranguejo | 7 | 1,2 s |
| <img src="./public/jogo/img/carimbos/orlando.png" width="40"/> | **Orlando**, Estados Unidos | jacaré e cone de obra | 8 | 1,1 s |

```mermaid
flowchart LR
    A[🏃 Corgi corre<br/>e pula] --> B{💥 Bateu?}
    B -- Sim --> G[✈️ Voo cancelado<br/>tenta de novo]
    G --> A
    B -- Não --> C[🚩 Fim do destino]
    C --> D[🛂 Carimbo no passaporte]
    D --> F[(💾 Tabela carimbo<br/>no MySQL)]
    D --> E[🎨 Skin liberada]
    C --> H[🌄 Próximo destino,<br/>mais rápido]
    H --> A
```

O jogo nasceu do **JumpGoat**, de Fabricio Lima (licença MIT, texto em [`docs/licencas/`](./docs/licencas/)). Foi refatorado com o tema de viagem: personagem, obstáculos, cenários, carimbos e interface novos.

---

## 🖼️ Telas

<table>
  <tr>
    <td width="50%" align="center"><img src="./docs/readme/tela-home.png" alt="Página inicial"/><br/><b>Página inicial</b> (pública)</td>
    <td width="50%" align="center"><img src="./docs/readme/tela-login.png" alt="Login"/><br/><b>Login</b></td>
  </tr>
  <tr>
    <td width="50%" align="center"><img src="./docs/readme/tela-dashboard.png" alt="Dashboard"/><br/><b>Dashboard</b></td>
    <td width="50%" align="center"><img src="./docs/readme/tela-calculadora.png" alt="Calculadora de custo"/><br/><b>Calculadora de custo</b></td>
  </tr>
  <tr>
    <td colspan="2" align="center"><img src="./docs/readme/tela-jogo-inicio.png" width="70%" alt="Tela inicial do Jogo do Passaporte"/><br/><b>Tela inicial do jogo</b></td>
  </tr>
</table>

---

## ✨ Funcionalidades

| | Tela | O que faz |
|:-:|---|---|
| 🏠 | **Página inicial** | Apresentação, os destinos (lidos do banco) e o convite para criar a conta |
| 📝 | **Cadastro e login** | Nome, e-mail e senha, com validação em JavaScript antes de chegar na API |
| 📊 | **Dashboard** | Escolha do tipo de viagem e dos dias (7, 15 ou 30), gráfico de custo por pessoa (voo + hospedagem), destino mais barato, voo mais barato, melhor época e os seus carimbos |
| 🧮 | **Calculadora** | Destino, tipo de viagem, de 1 a 90 dias e de 1 a 10 pessoas. Gera um recibo em reais e na moeda local |
| 🙋 | **Sobre mim** | A trajetória e as fotos de cada viagem |
| 🏃 | **Jogo do Passaporte** | 7 destinos, carimbos salvos no banco e skins liberadas |
| 🎨 | **Skins** | Escolhidas na barra lateral e salvas no usuário |

### 🧮 Como o custo é calculado

```
custo por pessoa = voo (ida e volta, saindo de SP) + diária × dias
custo total      = custo por pessoa × pessoas
moeda local      = custo total ÷ cotação da moeda em reais
```

---

## 🎨 Skins

Cada carimbo libera a skin do destino. A skin troca a cor de fundo, a cor de destaque e a fonte do site inteiro por meio de variáveis CSS.

| Skin | Fundo | Destaque | Fonte |
|---|:-:|:-:|---|
| 🛂 **Passaporte** (padrão) | ![#0B132B](https://img.shields.io/badge/-0B132B-0B132B?style=flat-square) | ![#E0B04A](https://img.shields.io/badge/-E0B04A-E0B04A?style=flat-square) | VT323 |
| 🇨🇱 **Chile** | ![#2B1A12](https://img.shields.io/badge/-2B1A12-2B1A12?style=flat-square) | ![#E76F51](https://img.shields.io/badge/-E76F51-E76F51?style=flat-square) | Jersey 20 |
| 🇦🇷 **Argentina** | ![#2A0C1B](https://img.shields.io/badge/-2A0C1B-2A0C1B?style=flat-square) | ![#74ACDF](https://img.shields.io/badge/-74ACDF-74ACDF?style=flat-square) | Jersey 15 |
| 🇪🇸 **Espanha** | ![#2A0A0A](https://img.shields.io/badge/-2A0A0A-2A0A0A?style=flat-square) | ![#F1BF00](https://img.shields.io/badge/-F1BF00-F1BF00?style=flat-square) | Silkscreen |
| 🇵🇹 **Portugal** | ![#0A1F3D](https://img.shields.io/badge/-0A1F3D-0A1F3D?style=flat-square) | ![#6FB1E8](https://img.shields.io/badge/-6FB1E8-6FB1E8?style=flat-square) | Jersey 10 |
| 🇬🇮 **Gibraltar** | ![#1C1F26](https://img.shields.io/badge/-1C1F26-1C1F26?style=flat-square) | ![#F25C5C](https://img.shields.io/badge/-F25C5C-F25C5C?style=flat-square) | Handjet |
| 🇲🇿 **Moçambique** | ![#06282B](https://img.shields.io/badge/-06282B-06282B?style=flat-square) | ![#1CC5B7](https://img.shields.io/badge/-1CC5B7-1CC5B7?style=flat-square) | Pixelify Sans |
| 🇺🇸 **Estados Unidos** | ![#120B3A](https://img.shields.io/badge/-120B3A-120B3A?style=flat-square) | ![#FF7AB6](https://img.shields.io/badge/-FF7AB6-FF7AB6?style=flat-square) | Jersey 25 |

Os títulos usam sempre a **Press Start 2P**, a fonte de fliperama do site.

---

## 🌍 Destinos

| | País | Cidades | Quando |
|:-:|---|---|---|
| 🇨🇱 | **Chile** | Deserto do Atacama | 11/2016 a 02/2017 |
| 🇦🇷 | **Argentina** | Mendoza | 12/2023 a 01/2024 |
| 🇪🇸 | **Espanha** | Madrid, Sevilha, Utrera, Cádiz, Ronda | 06/2024 a 07/2024 |
| 🇵🇹 | **Portugal** | Lisboa, Algarve, Portimão | 07/2024 |
| 🇬🇮 | **Gibraltar** | Gibraltar | 07/2024 a 08/2024 |
| 🇲🇿 | **Moçambique** | Maputo, Ponta do Ouro | 08/2024 a 10/2024 |
| 🇺🇸 | **Estados Unidos** | Orlando | 09/2026 |

---

## 🏗️ Arquitetura

O Passport segue a arquitetura da API [web-data-viz](https://github.com/BandTec/web-data-viz): o navegador chama a API com `fetch`, a rota passa para o controller, o controller valida e chama o model, e o model executa o SQL no MySQL da VM.

```mermaid
flowchart LR
    U[🧭 Navegador<br/>HTML · CSS · JS] -- fetch --> R[🛣️ routes]
    subgraph API[API Node.js + Express]
        R --> C[🎮 controllers] --> M[📦 models]
    end
    M -- SQL --> DB[(🐬 MySQL<br/>VM Lubuntu)]
```

### 🛣️ Rotas da API

| Método | Rota | Para quê |
|:-:|---|---|
| `POST` | `/usuarios/cadastrar` | Cria a conta |
| `POST` | `/usuarios/autenticar` | Faz o login |
| `PUT` | `/usuarios/tipo/:idUsuario` | Salva o tipo de viagem preferido |
| `PUT` | `/usuarios/skin/:idUsuario` | Salva a skin escolhida |
| `GET` | `/viagens/tipos` | Lista os tipos de viagem |
| `GET` | `/viagens/destinos` | Lista os destinos |
| `GET` | `/viagens/custos/:idTipoViagem` | Custos de cada destino para um tipo de viagem |
| `POST` | `/carimbos/registrar` | Grava o carimbo ganho no jogo |
| `GET` | `/carimbos/skins/:idUsuario` | Lista as skins e quais estão liberadas |
| `GET` | `/fotos/:idDestino` | Fotos do carrossel de um destino (Sobre mim) |
| `GET` | `/fotos/familia` | Fotos do carrossel da família (Sobre mim) |

### 🗄️ Modelo de dados

```mermaid
erDiagram
    TIPO_VIAGEM ||--o{ USUARIO : prefere
    TIPO_VIAGEM ||--o{ CUSTO : define
    DESTINO ||--o{ CUSTO : tem
    DESTINO ||--o{ USUARIO : "skin escolhida"
    USUARIO ||--o{ CARIMBO : conquista
    DESTINO ||--o{ CARIMBO : gera
    DESTINO |o--o{ FOTO : "aparece em"

    USUARIO {
        int id PK
        varchar nome
        varchar email
        varchar senha
        int fk_tipo_viagem FK
        int fk_skin FK
    }
    TIPO_VIAGEM {
        int id PK
        varchar nome
        varchar descricao
    }
    DESTINO {
        int id PK
        varchar pais
        varchar cidades
        date inicio_viagem
        date fim_viagem
        varchar melhor_epoca
        char moeda
        decimal cotacao_real
        char cor_fundo
        char cor_botao
        varchar fonte
    }
    CUSTO {
        int id PK
        int fk_destino FK
        int fk_tipo_viagem FK
        decimal valor_voo
        decimal valor_diaria
    }
    CARIMBO {
        int fk_usuario PK, FK
        int fk_destino PK, FK
        datetime data_conquista
        int pontuacao
    }
    FOTO {
        int id PK
        int fk_destino FK "NULL = família"
        varchar caminho
        varchar legenda
    }
```

A tabela `foto` guarda só o caminho da imagem (em `public/assets/img/`) e a legenda. As fotos com `fk_destino` nulo são as da família, mostradas no carrossel do topo do Sobre mim.

### 📁 Pastas

```
Passport/
├── app.js                  # sobe o Express e liga as rotas
├── src/
│   ├── routes/             # usuarios, viagens, carimbos e fotos
│   ├── controllers/        # validam os dados e respondem
│   ├── models/             # o SQL de cada consulta
│   └── database/           # conexão e script-tabelas.sql
├── public/
│   ├── index.html          # página inicial (pública)
│   ├── apresentacao.html   # slides da apresentação para a banca
│   ├── login.html · cadastro.html
│   ├── dashboard/          # dashboard, calculadora e sobre mim
│   ├── jogo/               # telas e imagens do Jogo do Passaporte
│   ├── css/  ·  js/        # estilos e scripts de cada tela
│   ├── assets/img/         # fotos das viagens e da família (carrosséis)
│   └── assets/fontes/      # fontes pixel art (licença OFL)
├── ferramentas/sprites/     # scripts Python que geram os sprites do jogo
└── docs/                   # licenças e imagens deste README
```

---

## 🚀 Como executar

```bash
# 1. Clone o repositório
git clone https://github.com/FerKaGe/Passport.git
cd Passport

# 2. Instale as dependências
npm install

# 3. Crie o banco no MySQL da VM com o script
#    src/database/script-tabelas.sql

# 4. Copie o modelo de configuração e preencha o acesso ao banco
cp .env.example .env.dev

# 5. Inicie a aplicação
npm start
```

Depois acesse `http://localhost:3333` no navegador. 🌐

---

## 📜 Licenças

O código segue a licença [MIT](./LICENSE) da web-data-viz. As licenças do JumpGoat, da Glass Sidebar e do Chart.js estão em [`docs/licencas/`](./docs/licencas/), e cada fonte tem a sua licença OFL em [`public/assets/fontes/`](./public/assets/fontes/).

---

<p align="center">
  <img src="./docs/readme/rodape.png" width="100%" alt="Boa viagem!"/>
</p>

<p align="center">
  Feito por <a href="https://github.com/FerKaGe"><b>FerKaGe</b></a> · Projeto Individual · SPTech 2026.2
</p>
