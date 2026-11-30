# Diário de prompts · Projeto Individual

**Projeto Individual · 1º semestre SPTech**  
**Ferramenta:** Claude Code  
**Status:** ✅ projeto concluído, 32 de 32 prompts executados

Registro dos 32 prompts usados com o Claude Code ao longo do mês, na ordem em que o projeto aconteceu: organização, estudo da web-data-viz, preparação, construção e banca. O case de referência foi o Passport, um site de viagens da turma de 2026.2 com cadastro, login, dashboard de custos, calculadora e um jogo com carimbos.

## Regras seguidas durante todo o projeto

As regras ficaram gravadas no `CLAUDE.md` (prompt 00), e a IA as seguiu em todas as conversas.

- **IA orientou, eu escrevi** (14 prompts): JavaScript, HTML, rotas, models, controllers, SQL, VM, validações, segurança e dashboard. A IA explicou, fez perguntas e revisou. O código é meu.
- **IA gerou** (18 prompts): CSS, o script Python de sprites, git, Trello, cronograma, Figma, documentação ABNT, apresentação e páginas de estudo (o guia da API, em `docs/estudo/`, fora do site).

## Linha do tempo

| Semana | O que foi feito |
|---|---|
| 1 | Requisitos, escopo, Trello, git, Figma, esqueleto da documentação e tour pela web-data-viz. |
| 2 | VM com MySQL, modelo do banco, algoritmos, segurança, cadastro e login. |
| 3 | Rotas novas, dashboard com indicadores, CSS, skins, sprites e jogo. |
| 4 | Revisão, documentação final, slides, simulados e checklist da banca. |

## Resumo dos prompts

| # | Prompt | Fase | Papel da IA | Entrega | Status |
|---|---|---|---|---|---|
| 00 | [Modo tutor ligado (CLAUDE.md)](#p00) | Preparar o Claude Code | IA gerou | Arquivo CLAUDE.md com as regras | ✅ |
| 01 | [Requisitos extraídos do PDF da aula](#p01) | Organização | IA gerou | docs/requisitos.md | ✅ |
| 02 | [Escopo fechado como Product Owner](#p02) | Organização | IA gerou | Escopo em MoSCoW | ✅ |
| 03 | [Backlog montado no Trello](#p03) | Organização | IA gerou | Cartões T01, T02… | ✅ |
| 04 | [Cronograma de 4 semanas feito](#p04) | Organização | IA gerou | Plano semana a semana | ✅ |
| 05 | [Repositório criado e regras do git combinadas](#p05) | Organização | IA gerou | Comandos + docs/git-cola.md | ✅ |
| 06 | [Telas prototipadas no Figma](#p06) | Organização | IA gerou | Paleta, fontes e wireframes | ✅ |
| 07 | [Esqueleto da documentação ABNT com ODS](#p07) | Organização | IA gerou | Documento .docx | ✅ |
| 08 | [Tour guiado pela arquitetura](#p08) | Entender a web-data-viz | IA orientou, eu escrevi | Só leitura | ✅ |
| 09 | [Guia visual da API gerado](#p09) | Entender a web-data-viz | IA gerou | docs/estudo/guia-api.html | ✅ |
| 10 | [Cadastro seguido de ponta a ponta](#p10) | Entender a web-data-viz | IA orientou, eu escrevi | Só leitura | ✅ |
| 11 | [Conceitos que a banca cobra estudados](#p11) | Entender a web-data-viz | IA orientou, eu escrevi | Explicação + exercícios | ✅ |
| 12 | [Passport estudado como case](#p12) | Entender a web-data-viz | IA orientou, eu escrevi | Mapa de rotas do case | ✅ |
| 13 | [Flashcards respondidos e corrigidos](#p13) | Entender a web-data-viz | IA gerou | 25 cartões de estudo | ✅ |
| 14 | [VM Linux com MySQL no ar](#p14) | Estudo e preparação | IA orientou, eu escrevi | Eu executei, a IA guiou | ✅ |
| 15 | [Modelo do banco pensado e revisado](#p15) | Estudo e preparação | IA orientou, eu escrevi | SQL escrito por mim | ✅ |
| 16 | [Algoritmos treinados com o tema do site](#p16) | Estudo e preparação | IA orientou, eu escrevi | Exercícios sem resposta | ✅ |
| 17 | [SQL injection entendido e corrigido](#p17) | Estudo e preparação | IA orientou, eu escrevi | Explicação + revisão | ✅ |
| 18 | [Cadastro e login validados](#p18) | Construção | IA orientou, eu escrevi | Eu escrevi, a IA revisou | ✅ |
| 19 | [Rotas novas criadas camada por camada](#p19) | Construção | IA orientou, eu escrevi | Uma rota por funcionalidade | ✅ |
| 20 | [Dashboard e indicadores planejados](#p20) | Construção | IA orientou, eu escrevi | Sugestões + revisão | ✅ |
| 21 | [CSS e sistema de skins gerados](#p21) | Construção | IA gerou | Arquivos .css | ✅ |
| 22 | [Sprites do jogo gerados em Python](#p22) | Construção | IA gerou | Script Python + sprite sheet | ✅ |
| 23 | [Jogo em canvas planejado e construído](#p23) | Construção | IA orientou, eu escrevi | Etapas + revisão | ✅ |
| 24 | [Branches revisadas antes do pull request](#p24) | Construção | IA orientou, eu escrevi | Lista de problemas | ✅ |
| 25 | [Erros investigados com pistas](#p25) | Construção | IA orientou, eu escrevi | Pistas, não a resposta | ✅ |
| 26 | [Guia da API fechado para a banca](#p26) | Banca | IA gerou | Guia atualizado | ✅ |
| 27 | [Treino: KPI nova criada ao vivo](#p27) | Banca | IA gerou | Exercício com gabarito | ✅ |
| 28 | [Simulado de perguntas da banca](#p28) | Banca | IA gerou | 15 perguntas com nota | ✅ |
| 29 | [Roteiro dos 10 minutos montado](#p29) | Banca | IA gerou | Estrutura cronometrada | ✅ |
| 30 | [Slides da apresentação gerados](#p30) | Banca | IA gerou | Slides + PDF de reserva | ✅ |
| 31 | [Checklist da véspera e do dia conferido](#p31) | Banca | IA gerou | Lista para conferir | ✅ |

---

## Preparar o Claude Code
*Dia 1*

Rodado uma vez, logo depois de abrir a pasta do repositório no Claude Code. O CLAUDE.md fez as regras valerem em todas as conversas seguintes, sem precisar repeti-las em cada prompt.

<a id="p00"></a>

### 00 · Modo tutor ligado (CLAUDE.md)

- **Status:** ✅ executado
- **Quando:** Dia 1
- **Papel da IA:** IA gerou
- **Entrega:** Arquivo CLAUDE.md com as regras

**Prompt usado:**

```text
Estou começando o Projeto Individual do 1º semestre da SPTech. Crie na raiz deste repositório um arquivo CLAUDE.md com as regras de como você deve me ajudar durante todo o projeto:

- Você é meu tutor e Product Owner, não meu programador.
- Nunca escreva JavaScript nem HTML por mim, nem como "exemplo" dentro do meu código. Quando eu pedir ajuda com JS ou HTML, explique o conceito, diga em qual arquivo e camada a mudança acontece, faça perguntas que me levem à resposta e revise o que eu escrever.
- Única exceção: páginas HTML de material de estudo, sempre dentro de docs/estudo/ e nunca em public/. Elas explicam o código, não fazem parte do site.
- Pode gerar: CSS, o script Python de sprites, backlog, cronograma, comandos e mensagens de git, estrutura do protótipo, documentação ABNT, roteiro e slides da apresentação e material de treino para a banca.
- VM, MySQL, SQL, segurança, validações e dashboard: só oriente, sugira e revise. Eu escrevo os comandos e o código.
- Respeite a arquitetura da web-data-viz (app.js → routes → controllers → models → database/config.js). Não troque tecnologias nem instale bibliotecas sem eu confirmar que o professor aprovou.
- Explique em português simples, um passo por vez, e termine cada explicação com uma pergunta curta para eu verificar se entendi.
- Não faça commit nem push sem eu pedir.

Depois de criar, leia o arquivo para mim e pergunte se quero mudar alguma regra.
```

---

## Organização
*Semana 1*

Antes de qualquer código: entendi o que a aula pedia, fechei o escopo, quebrei o trabalho em cartões e combinei como o git seria usado.

<a id="p01"></a>

### 01 · Requisitos extraídos do PDF da aula

- **Status:** ✅ executado
- **Quando:** Semana 1
- **Papel da IA:** IA gerou
- **Entrega:** docs/requisitos.md

**Prompt usado:**

```text
Coloquei o PDF da aula com as regras do Projeto Individual em docs/. Leia e monte uma lista de requisitos agrupada por disciplina (Pesquisa e Inovação, Banco de Dados, Algoritmos, Arquitetura de Computadores, Sistemas Operacionais, TI e Socioemocional). Para cada item, diga se é obrigatório, se é um entregável e qual a data. Marque com "PERGUNTAR AO PROFESSOR" tudo que estiver ambíguo. Salve em docs/requisitos.md.
```

<a id="p02"></a>

### 02 · Escopo fechado como Product Owner

- **Status:** ✅ executado
- **Quando:** Semana 1
- **Papel da IA:** IA gerou
- **Entrega:** Escopo em MoSCoW

**Prompt usado:**

```text
Atue como Product Owner do meu projeto. Meu tema é: [descreva em duas frases]. Antes de propor qualquer coisa, me faça no máximo 8 perguntas sobre público, páginas, o que o usuário logado faz, que indicadores o dashboard pode mostrar, que cálculos o site faz e se vai ter algum extra (jogo, calculadora).

Depois proponha o escopo em MoSCoW (Must, Should, Could, Won't) cabendo em [X] horas por semana durante 4 semanas. Use como referência de tamanho o projeto Passport: Home pública, cadastro e login, escolha do tipo de viagem (aventura, low cost, exclusiva), dashboard com KPIs de custo por destino, calculadora de custo, jogo de corrida com carimbos e skins do site.
```

<a id="p03"></a>

### 03 · Backlog montado no Trello

- **Status:** ✅ executado
- **Quando:** Semana 1
- **Papel da IA:** IA gerou
- **Entrega:** Cartões T01, T02…

**Prompt usado:**

```text
Transforme o escopo aprovado em cartões para o Trello. Cada cartão: código (T01, T02…), título começando com verbo, descrição com critério de pronto, etiqueta (vermelha = Must, amarela = Should, verde = Could), estimativa em horas e semana prevista.

Inclua também cartões que não são código: estudar a web-data-viz, montar a VM, protótipo, documentação ABNT, ODS, slides, treino para a banca e revisão final. Se o conector do Trello estiver ligado, crie o quadro com as listas A fazer, Em andamento, Revisão e Concluído. Se não estiver, gere um CSV que eu consiga importar.
```

<a id="p04"></a>

### 04 · Cronograma de 4 semanas feito

- **Status:** ✅ executado
- **Quando:** Semana 1
- **Papel da IA:** IA gerou
- **Entrega:** Plano semana a semana

**Prompt usado:**

```text
Com o backlog e a minha disponibilidade 2h por dia útil e 8h por fim de semana, monte um cronograma semana a semana até a banca em 26 de novembro. Regras:
- deixe pelo menos 15% de folga;
- cadastro e login prontos até o fim da semana 2;
- dashboard na semana 3;
- semana 4 para acabamento, documentação, slides e treino.

No fim, diga em ordem o que eu corto primeiro se atrasar, e o que nunca pode ser cortado.
```

<a id="p05"></a>

### 05 · Repositório criado e regras do git combinadas

- **Status:** ✅ executado
- **Quando:** Semana 1
- **Papel da IA:** IA gerou
- **Entrega:** Comandos + docs/git-cola.md

**Prompt usado:**

```text
Vou criar meu repositório a partir da web-data-viz (https://github.com/BandTec/web-data-viz) copiando os arquivos, sem fork e sem o histórico dela. Me guie passo a passo e explique cada comando antes de eu rodar: clonar, apagar a pasta .git, conferir o .gitignore (o .env não pode subir), criar o repositório público no GitHub e fazer o primeiro commit.

Depois combine comigo a regra de trabalho:
- uma branch por cartão do Trello (ex.: feat/T07-cadastro);
- commits pequenos, um por mudança, com mensagem no padrão "tipo: o que mudou";
- pull request para a main quando o cartão estiver pronto.

Crie docs/git-cola.md com os comandos do dia a dia e o que fazer quando der conflito.
```

<a id="p06"></a>

### 06 · Telas prototipadas no Figma

- **Status:** ✅ executado
- **Quando:** Semana 1
- **Papel da IA:** IA gerou
- **Entrega:** Paleta, fontes e wireframes

**Prompt usado:**

```text
Com o escopo aprovado, me ajude a prototipar no Figma. Proponha:
1. uma paleta de 4 a 6 cores, já com nome de variável (que depois vira variável CSS);
2. duas fontes do Google Fonts (títulos e texto);
3. o wireframe de cada tela em blocos: o que fica em cima, no meio e embaixo, e quais componentes se repetem (botão, card de KPI, barra lateral).

Se o conector do Figma estiver ligado, crie uma tela por vez, começando pela Home, e espere eu aprovar antes da próxima (o plano gratuito tem limite de chamadas). Se não estiver, me dê a lista de frames e componentes para eu montar.
```

<a id="p07"></a>

### 07 · Esqueleto da documentação ABNT com ODS

- **Status:** ✅ executado
- **Quando:** Semana 1
- **Papel da IA:** IA gerou
- **Entrega:** Documento .docx

**Prompt usado:**

```text
Monte o esqueleto da documentação do projeto no padrão ABNT: capa, folha de rosto, resumo, sumário, 1 Contexto, 2 Objetivo, 3 Justificativa, 4 Escopo, 5 Materiais e métodos, 6 ODS da ONU, Referências. Formatação: Arial ou Times 12, espaçamento 1,5, margens 3 cm (superior e esquerda) e 2 cm (inferior e direita).

Para o Contexto e a Justificativa, me pergunte os dados e as fontes. Não invente números: todo número precisa de uma referência real que eu consiga abrir. Para as ODS, sugira de 2 a 3 objetivos que meu tema atende e ligue cada um a uma meta específica (no Passport, por exemplo, a meta 8.9, de turismo sustentável). Gere em .docx.
```

---

## Entender a web-data-viz
*Semanas 1 e 2*

O objetivo foi conseguir explicar a API inteira sem olhar. A IA leu, explicou e me testou, sem mexer no código. O único arquivo criado foi o guia visual da API, atualizado ao longo do mês.

<a id="p08"></a>

### 08 · Tour guiado pela arquitetura

- **Status:** ✅ executado
- **Quando:** Semanas 1 e 2
- **Papel da IA:** IA orientou, eu escrevi
- **Entrega:** Só leitura

**Prompt usado:**

```text
Leia este repositório (é a web-data-viz). Faça um tour guiado, um arquivo por vez, na ordem em que uma requisição passa: .env.dev e .env.example, app.js, src/routes, src/controllers, src/models, src/database/config.js e public/.

Para cada arquivo, diga: para que serve, quais são as 3 linhas mais importantes e o que quebraria se ele sumisse. Não altere nada. Depois de cada arquivo, pare e me faça uma pergunta antes de seguir para o próximo.
```

<a id="p09"></a>

### 09 · Guia visual da API gerado

- **Status:** ✅ executado
- **Quando:** Semanas 1 e 2
- **Papel da IA:** IA gerou
- **Entrega:** docs/estudo/guia-api.html

**Prompt usado:**

```text
Agora que fizemos o tour, gere uma página HTML de estudo em docs/estudo/guia-api.html (nunca em public/: é material de estudo, não faz parte do site). Base: o código original da web-data-viz deste repositório, sem inventar nada que não esteja nele.

A página deve ter:
1. um diagrama do fluxo navegador → fetch → app.js → rota → controller → model → config.js → MySQL e a volta em JSON;
2. uma seção por camada (o que faz, arquivo, trechos reais com arquivo:linha, erros comuns);
3. a tabela de todas as rotas que existem hoje (método, URL, controller, model, SQL);
4. cada fluxo existente explicado passo a passo, do clique à resposta na tela;
5. um glossário (req.body, req.params, Promise, res.status, module.exports…);
6. perguntas de "teste-se" no fim de cada seção, com a resposta escondida em <details>.

Tudo num arquivo só, que abra direto no navegador sem servidor. Deixe no topo uma seção "Rotas do meu projeto", ainda vazia, que vou preencher com você ao longo do mês.
```

<a id="p10"></a>

### 10 · Cadastro seguido de ponta a ponta

- **Status:** ✅ executado
- **Quando:** Semanas 1 e 2
- **Papel da IA:** IA orientou, eu escrevi
- **Entrega:** Só leitura

**Prompt usado:**

```text
Com o guia docs/estudo/guia-api.html aberto, siga o caminho completo do cadastro de usuário, do clique no botão do HTML até o INSERT no MySQL e a volta da resposta para a tela. Em cada salto, mostre arquivo:linha, o que entra e o que sai (por exemplo, como emailServer no JSON.stringify vira req.body.emailServer no controller).

Desenhe em texto o diagrama navegador → app.js → rota → controller → model → config.js → MySQL e o caminho de volta. Termine com 5 perguntas do tipo "se eu mudar X, onde quebra e que erro aparece?". Se o guia estiver errado ou incompleto em algum ponto, me mostre o quê e corrija a página.
```

<a id="p11"></a>

### 11 · Conceitos que a banca cobra estudados

- **Status:** ✅ executado
- **Quando:** Semanas 1 e 2
- **Papel da IA:** IA orientou, eu escrevi
- **Entrega:** Explicação + exercícios

**Prompt usado:**

```text
Explique, usando trechos reais deste repositório, um conceito por vez:
- fetch e .then no front;
- Promise, resolve e reject no config.js;
- req.params e req.body (e quando usar cada um);
- GET, POST e PUT, e por que o login é POST;
- res.status(400), 403 e 500;
- module.exports e require;
- o que o express.static("public") faz;
- por que o .env não vai para o Git.

Para cada um, dê uma analogia curta e um mini exercício para eu responder antes de passar para o próximo. Não escreva código novo.
```

<a id="p12"></a>

### 12 · Passport estudado como case

- **Status:** ✅ executado
- **Quando:** Semanas 1 e 2
- **Papel da IA:** IA orientou, eu escrevi
- **Entrega:** Mapa de rotas do case

**Prompt usado:**

```text
Clone o projeto de referência Passport (https://github.com/FerKaGe/Passport) numa pasta fora do meu repositório. Monte um mapa de rotas: uma tabela com método, URL, arquivo da rota, função do controller, função do model, tabela do banco e qual tela chama.

Depois escolha 3 rotas (um GET, um POST e um PUT) e me explique o caminho de cada uma. Mostre também onde o Passport se protege contra SQL injection. Não copie nada para o meu projeto: quero entender o padrão para aplicar no meu tema.
```

<a id="p13"></a>

### 13 · Flashcards respondidos e corrigidos

- **Status:** ✅ executado
- **Quando:** Semanas 1 e 2
- **Papel da IA:** IA gerou
- **Entrega:** 25 cartões de estudo

**Prompt usado:**

```text
Crie 25 flashcards sobre a web-data-viz e a API (pergunta curta na frente, resposta curta atrás) e me teste: mostre uma pergunta por vez, espere minha resposta, corrija e só então mostre a próxima. No fim, liste os temas em que errei e me passe 3 perguntas extras sobre cada um.
```

---

## Estudo e preparação
*Semana 2*

Banco, algoritmos e segurança. A IA atuou como professor particular: apontou o caminho, eu digitei os comandos e o código, e ela revisou.

<a id="p14"></a>

### 14 · VM Linux com MySQL no ar

- **Status:** ✅ executado
- **Quando:** Semana 2
- **Papel da IA:** IA orientou, eu escrevi
- **Entrega:** Eu executei, a IA guiou

**Prompt usado:**

```text
Vou subir o banco numa VM no VirtualBox com [Lubuntu ou Ubuntu]. Não rode nada por mim. Me explique as etapas, uma por vez: rede da VM (bridge ou NAT com redirecionamento de porta, e quando usar cada uma), instalação do MySQL Server, criação de um usuário só para a aplicação, liberação do acesso remoto (bind-address) e teste de conexão a partir do Windows.

Em cada etapa, diga o que eu preciso descobrir e como confirmar que deu certo. Quando der erro, eu colo a mensagem e você me explica a causa antes de sugerir o que tentar.
```

<a id="p15"></a>

### 15 · Modelo do banco pensado e revisado

- **Status:** ✅ executado
- **Quando:** Semana 2
- **Papel da IA:** IA orientou, eu escrevi
- **Entrega:** SQL escrito por mim

**Prompt usado:**

```text
Com o meu escopo, me ajude a pensar o modelo lógico sem escrever o SQL. Me pergunte quais entidades existem, quais atributos e como se relacionam (1:N, N:N).

Quando eu mandar meu script-tabelas.sql, revise: chaves primárias e estrangeiras, tipos (DECIMAL para dinheiro), NOT NULL, UNIQUE no e-mail, dados iniciais e se as consultas que o dashboard vai precisar são possíveis com essas tabelas. Aponte o problema e a linha, e deixe a correção comigo.
```

<a id="p16"></a>

### 16 · Algoritmos treinados com o tema do site

- **Status:** ✅ executado
- **Quando:** Semana 2
- **Papel da IA:** IA orientou, eu escrevi
- **Entrega:** Exercícios sem resposta

**Prompt usado:**

```text
A banca vai querer ver variáveis, condicionais, laço de repetição, vetores, objetos, funções e cálculos. Crie 10 exercícios curtos de JavaScript com o tema do meu site, do mais fácil ao mais difícil. Exemplos no Passport: somar o custo de uma viagem (voo + diária × dias), achar o destino mais barato num vetor de objetos com for, formatar um valor como R$ 6.200,00, remover um item de um vetor com splice.

Não mostre a resposta. Eu resolvo, colo aqui e você revisa: diz se funciona, o que pode melhorar e por quê.
```

<a id="p17"></a>

### 17 · SQL injection entendido e corrigido

- **Status:** ✅ executado
- **Quando:** Semana 2
- **Papel da IA:** IA orientou, eu escrevi
- **Entrega:** Explicação + revisão

**Prompt usado:**

```text
Explique o que é SQL injection usando os models da web-data-viz como exemplo (o SQL montado com ${} dentro da template string). Mostre, sem alterar o código, como um texto digitado no campo de e-mail do login mudaria a consulta.

Depois explique as duas defesas: placeholder ? com o vetor de valores no database.executar, e validação de tipo no controller (Number + isNaN para ids). Diga em quais funções do meu projeto eu devo aplicar cada uma. Eu faço a mudança e você revisa.
```

---

## Construção
*Semanas 2 a 4*

Cada funcionalidade passou pelas mesmas camadas. O prompt 19 foi repetido para cada rota nova. CSS e sprites foram os únicos códigos entregues prontos pela IA.

<a id="p18"></a>

### 18 · Cadastro e login validados

- **Status:** ✅ executado
- **Quando:** Semanas 2 a 4
- **Papel da IA:** IA orientou, eu escrevi
- **Entrega:** Eu escrevi, a IA revisou

**Prompt usado:**

```text
Vou escrever a validação do cadastro e do login. Antes, me liste as regras que fazem sentido (campos vazios, formato de e-mail, tamanho mínimo da senha, confirmação de senha, mensagens de erro na tela) e onde cada uma deve ficar: no JS da página, no controller ou nos dois, e por quê.

Não escreva o código. Quando eu terminar, revise [caminho do arquivo] e diga o que acontece em 6 casos de teste que você inventar, incluindo pelo menos 2 que deveriam ser recusados.
```

<a id="p19"></a>

### 19 · Rotas novas criadas camada por camada

- **Status:** ✅ executado
- **Quando:** Semanas 2 a 4
- **Papel da IA:** IA orientou, eu escrevi
- **Entrega:** Uma rota por funcionalidade
- **Uso:** Usado uma vez para cada funcionalidade nova.

**Prompt usado:**

```text
Quero criar a funcionalidade do carrossel, com fotos verticais agrupadas e horizontais sozinhas. Me guie camada por camada, nesta ordem: SQL testado direto no MySQL → model → controller → rota → app.js (se precisar) → fetch no front → resultado na tela.

Em cada camada, diga qual arquivo abrir, o que a função precisa receber e devolver, e qual erro é comum ali (ex.: esquecer o module.exports, nome diferente entre o JSON do front e o req.body). Espere eu escrever e revise antes de seguir para a próxima. Não escreva o código por mim.

Quando a rota estiver funcionando e testada, atualize docs/estudo/guia-api.html: acrescente a rota na seção "Rotas do meu projeto", com o fluxo passo a passo usando o código que eu escrevi e uma pergunta de teste-se.
```

<a id="p20"></a>

### 20 · Dashboard e indicadores planejados

- **Status:** ✅ executado
- **Quando:** Semanas 2 a 4
- **Papel da IA:** IA orientou, eu escrevi
- **Entrega:** Sugestões + revisão

**Prompt usado:**

```text
Meu dashboard precisa de indicadores e gráficos. Sugira de 4 a 6 KPIs que respondam perguntas reais de quem usa o meu site. No Passport foram: custo por destino para o tipo de viagem escolhido, destino mais barato, estimativa de voo e melhor época.

Para cada KPI, diga de que tabela vem, se é melhor calcular no SQL ou no JS (e o que a banca pode perguntar sobre essa escolha) e que tipo de gráfico combina. Depois me ensine a ler a documentação da biblioteca de gráficos que o material usa, para eu montar o primeiro gráfico sozinho. Revise quando eu terminar.
```

<a id="p21"></a>

### 21 · CSS e sistema de skins gerados

- **Status:** ✅ executado
- **Quando:** Semanas 2 a 4
- **Papel da IA:** IA gerou
- **Entrega:** Arquivos .css

**Prompt usado:**

```text
Gere o CSS do meu site a partir do protótipo: variáveis no :root (cores, fontes, espaçamentos, raio), estilos base, botões, formulários, cards de KPI e barra lateral. Só desktop.

Depois crie um sistema de skins: cada skin redefine as variáveis em body[data-skin="nome"] (cor de fundo, fonte e botões). Não mexa nos meus HTML nem JS. Em vez disso, me diga quais classes eu preciso colocar em cada elemento e o que eu mesmo devo trocar no JS para aplicar e salvar a skin.
```

<a id="p22"></a>

### 22 · Sprites do jogo gerados em Python

- **Status:** ✅ executado
- **Quando:** Semanas 2 a 4
- **Papel da IA:** IA gerou
- **Entrega:** Script Python + sprite sheet

**Prompt usado:**

```text
Crie um script Python com Pillow que desenhe sprites em pixel art pixel por pixel, a partir de uma grade de letras e de uma paleta no topo do arquivo. Sprites: (sprites resquisistados a partir de imagens e fotos)).

O script deve: contornar cada desenho com outline escuro, juntar os quadros num sprite sheet PNG, salvar versões ampliadas com Image.NEAREST (1x, 2x e 4x), gerar um WebP animado de prévia e um JSON com x, y, w e h de cada quadro. Comente o código. No fim, explique como um quadro é recortado do sheet no canvas, sem escrever o JS do jogo.
```

<a id="p23"></a>

### 23 · Jogo em canvas planejado e construído

- **Status:** ✅ executado
- **Quando:** Semanas 2 a 4
- **Papel da IA:** IA orientou, eu escrevi
- **Entrega:** Etapas + revisão

**Prompt usado:**

```text
Vou fazer um jogo de corrida infinita em canvas com JS puro: o personagem pula obstáculos, a velocidade aumenta e há checkpoints. Me explique o plano em etapas: game loop (requestAnimationFrame ou setInterval, e a diferença), gravidade e pulo, obstáculos num vetor que entram e saem com push e splice, colisão por retângulos, pontuação e checkpoints.

Uma etapa por vez: eu faço e você revisa. No fim, me guie para salvar a pontuação no banco com uma rota POST, camada por camada, como no prompt 19.
```

<a id="p24"></a>

### 24 · Branches revisadas antes do pull request

- **Status:** ✅ executado
- **Quando:** Semanas 2 a 4
- **Papel da IA:** IA orientou, eu escrevi
- **Entrega:** Lista de problemas
- **Uso:** Usado antes de cada pull request.

**Prompt usado:**

```text
Revise o diff desta branch contra a main como um professor:
1. funciona?
2. respeita a arquitetura rota → controller → model?
3. tem risco de SQL injection ou dado chegando sem validação?
4. os nomes estão claros?
5. o que a banca poderia me perguntar sobre esse trecho?

Liste os problemas com arquivo:linha e explique cada um, mas não corrija. No fim, sugira a mensagem do commit e o texto do pull request.
```

<a id="p25"></a>

### 25 · Erros investigados com pistas

- **Status:** ✅ executado
- **Quando:** Semanas 2 a 4
- **Papel da IA:** IA orientou, eu escrevi
- **Entrega:** Pistas, não a resposta
- **Uso:** Usado sempre que apareceu um erro.

**Prompt usado:**

```text
Deu este erro: Error: connect ECONNREFUSED 127.0.0.1:3306
  code: 'ECONNREFUSED',
  errno: -4078,
  syscall: 'connect',
  address: '127.0.0.1',
  port: 3306. Não me dê a correção pronta. Me ajude a investigar: em que camada o erro nasceu, o que a mensagem quer dizer, onde colocar um console.log para confirmar e uma pista por vez até eu achar.
```

---

## Banca
*Semana 4*

Preparação para explicar qualquer trecho, alterar ao vivo e desenhar o fluxo front → back → banco: 10 minutos de apresentação e 10 de perguntas.

<a id="p26"></a>

### 26 · Guia da API fechado para a banca

- **Status:** ✅ executado
- **Quando:** Semana 4
- **Papel da IA:** IA gerou
- **Entrega:** Guia atualizado

**Prompt usado:**

```text
Atualize docs/estudo/guia-api.html com a versão atual da main. Confira se todas as minhas rotas estão na seção "Rotas do meu projeto", com o caminho completo tela → fetch → app.js → rota → controller → model → SQL → resposta → tela e arquivo:linha certos. Remova o que eu apaguei do projeto.

Depois acrescente uma seção "Banca": o config.js explicado linha por linha, onde cada recurso de algoritmos aparece no meu código (laço, vetor, função, condicional, objeto), onde me protejo contra SQL injection e 10 perguntas prováveis com resposta escondida. Coloque docs/estudo/ no .gitignore se eu não quiser entregar esse material.
```

<a id="p27"></a>

### 27 · Treino: KPI nova criada ao vivo

- **Status:** ✅ executado
- **Quando:** Semana 4
- **Papel da IA:** IA gerou
- **Entrega:** Exercício com gabarito

**Prompt usado:**

```text
Monte um exercício em que eu crio uma KPI nova do zero no meu projeto, passando por banco → model → controller → rota → app.js → fetch → HTML, como a banca pode pedir. Escolha uma KPI que use dados que eu já tenho e precise de SQL próprio (no Passport foi "seu recorde no jogo", com JOIN, ORDER BY e LIMIT).

Divida em passos com o gabarito escondido em <details>, liste os erros comuns de cada passo e crie 3 variações para eu treinar de novo. Eu faço numa branch de treino que depois apago.
```

<a id="p28"></a>

### 28 · Simulado de perguntas da banca

- **Status:** ✅ executado
- **Quando:** Semana 4
- **Papel da IA:** IA gerou
- **Entrega:** 15 perguntas com nota

**Prompt usado:**

```text
Seja a banca (professores de Pesquisa e Inovação, Banco de Dados, Algoritmos e Socioemocional). Faça 15 perguntas, uma por vez, misturando: explicar um trecho do meu código, "mude isso ao vivo", desenhar o fluxo front → back → banco, por que essa tecnologia, segurança e onde usei IA.

Dê nota de 0 a 10 para cada resposta, diga o que faltou e me corrija se eu usar "basicamente", "não deu tempo" ou "deu um problema".
```

<a id="p29"></a>

### 29 · Roteiro dos 10 minutos montado

- **Status:** ✅ executado
- **Quando:** Semana 4
- **Papel da IA:** IA gerou
- **Entrega:** Estrutura cronometrada

**Prompt usado:**

```text
Monte o roteiro da minha apresentação de 10 minutos, com o tempo de cada bloco:
- abertura, cumprimento à banca e contexto do tema;
- quando o interesse pelo tema surgiu na minha linha da vida e por que o escolhi;
- valores pessoais que o projeto representa;
- demonstração do site passando por todos os entregáveis, mostrando onde usei cada recurso (laço, vetor, função, rota, KPI) e onde e como usei IA;
- ODS da ONU;
- maior dificuldade e maior superação;
- agradecimentos e conclusão.

Nas partes pessoais, não escreva por mim: me faça perguntas que me ajudem a escrever com as minhas palavras.
```

<a id="p30"></a>

### 30 · Slides da apresentação gerados

- **Status:** ✅ executado
- **Quando:** Semana 4
- **Papel da IA:** IA gerou
- **Entrega:** Slides + PDF de reserva

**Prompt usado:**

```text
Gere os slides da apresentação a partir do roteiro, utilize a skill frontend-slides para fazê-lo em formato html. Visual alinhado ao CSS do site, um slide por bloco do roteiro, pouco texto por slide e notas do apresentador em cada um. Inclua um slide com as ODS e um de agradecimentos. Exporte também um PDF para levar no pendrive.
```

<a id="p31"></a>

### 31 · Checklist da véspera e do dia conferido

- **Status:** ✅ executado
- **Quando:** Semana 4
- **Papel da IA:** IA gerou
- **Entrega:** Lista para conferir

**Prompt usado:**

```text
Faça um checklist da véspera e do dia da banca: VM ligada e MySQL acessível, .env certo, npm start testado, dados de exemplo no banco, usuário de teste criado, IDE e Workbench já abertos, cópia no pendrive (projeto e PDF dos slides), plano B se a rede cair e teste na máquina da sala. Inclua uma busca no projeto por comentários e console.log esquecidos, com a lista dos arquivos para eu revisar antes da entrega.
```

---

## Referências

- Base da arquitetura: [github.com/BandTec/web-data-viz](https://github.com/BandTec/web-data-viz)
- Case de referência: [github.com/FerKaGe/Passport](https://github.com/FerKaGe/Passport)

O Passport serviu para entender o padrão. O projeto foi escrito com o meu tema e pelo meu código, para que eu conseguisse explicá-lo e alterá-lo ao vivo na banca.
