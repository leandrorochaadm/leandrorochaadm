<div align="center">

# LEANDRO ROCHA DE BRITO

### Desenvolvedor Mobile Flutter Sênior

<sub>
  <a href="https://www.linkedin.com/in/leandrorochaadm">linkedin.com/in/leandrorochaadm</a> &nbsp;·&nbsp;
  <a href="https://github.com/leandrorochaadm">github.com/leandrorochaadm</a> &nbsp;·&nbsp;
  <a href="https://wa.me/5511997118447">(11) 99711-8447</a>
  <br>
  <a href="mailto:leandrorochaadm@gmail.com">leandrorochaadm@gmail.com</a> &nbsp;·&nbsp;
  <a href="https://portfolio.tektonsoftware.com.br">portfolio.tektonsoftware.com.br</a> &nbsp;·&nbsp;
  100% remoto &nbsp;·&nbsp;
  <b>Aberto a propostas</b>
  <br><br>
  <a href="curriculo-leandro-rocha-flutter.pdf"><b>📄 Baixar currículo em PDF</b></a>
</sub>

</div>

---

<div align="center">

**Projetos em destaque**<br>
[Lions Pontos](#-lions-pontos) · [Lista de Compras](#-lista-de-compras) · [Meu Tempo](#-meu-tempo) · [Flashcards Dev Sênior](#-flashcards-dev-sênior) · [tekton_core](#-tekton_core)

**Outros projetos**<br>
[Municípios do Brasil](#-municípios-do-brasil) · [Gerenciador de Tarefas](#-gerenciador-de-tarefas)

</div>

---

## Projetos em destaque

### 🦁 Lions Pontos

<img align="right" width="200" src="https://raw.githubusercontent.com/leandrorochaadm/lions-club-points/main/docs/screenshots/ranking.png" alt="Ranking do Lions Pontos">

Apura em tempo real o prêmio de associado mais atuante de clubes de serviço, no lugar da soma manual das atas em papel no fim do ano.

| Linguagem | Gerenciador de estado | Arquitetura |
|---|---|---|
| Dart · Flutter Web (PWA) | Riverpod 3 | Clean Architecture por feature |

**Banco de dados:** Supabase (PostgreSQL), com isolamento entre clubes por Row Level Security<br>
**Tecnologias:** GoRouter · Freezed · Cloudflare Workers<br>
**Testes:** unitários, de widget e golden

**Principais features**
- Ranking público por link fixo, aberto sem login, para circular no WhatsApp do clube
- Lançamento de participação com presença em lote, feito no celular logo depois da reunião
- Extrato de cada associado, mostrando de onde veio cada ponto
- Tabela de pontos configurável por clube, com dados de um clube isolados dos outros (Row Level Security no Supabase)
- Encerramento do ano leonístico com trava de escrita e exportação em planilha

[▶️ Abrir a demonstração](https://lions-pontos.tektonsoftwares.workers.dev/demo) · [💻 Código](https://github.com/leandrorochaadm/lions-club-points)

<br clear="right">

### 🛒 Lista de Compras

Mostra a um casal quanto gasta em quê, evita esquecer item no corredor e avisa quando um produto está caro.

| Linguagem | Gerenciador de estado | Arquitetura |
|---|---|---|
| Dart · Flutter Web (PWA) | Riverpod 3 (sem codegen) | MVVM oficial do Flutter |

**Banco de dados:** PocketBase (SQLite, com tempo real) e Hive CE no aparelho<br>
**Tecnologias:** GoRouter · Cloudflare Pages<br>
**Testes:** unitários e de widget

**Principais features**
- Lista compartilhada em tempo real entre os dois celulares, agrupada por categoria
- Lançamento rápido de uma compra inteira, com rascunho salvo e envio automático quando o sinal volta
- Calculadora de custo proporcional: qual embalagem sai mais barata por unidade
- Alerta de alta de preço e comparação entre mercados
- Relatórios de gasto por categoria, tipo e marca, e aviso ao chegar perto do teto do mês

[▶️ Abrir o app](https://shopping-list-ci3.pages.dev) · [💻 Código](https://github.com/leandrorochaadm/shopping_list)

### ⏱️ Meu Tempo

Bullet Journal digital com cronômetro por tarefa, para medir quanto tempo cada tarefa leva de verdade e planejar só o que cabe no dia.

| Linguagem | Gerenciador de estado | Arquitetura |
|---|---|---|
| Dart · Flutter (Android, iOS e PWA) | BLoC | Clean Architecture por feature |

**Banco de dados:** PocketBase (SQLite)<br>
**Tecnologias:** get_it + injectable · fpdart · GoRouter · Flutter Secure Storage<br>
**Testes:** unitários e de widget

**Principais features**
- Tarefas em até 3 níveis, listas por área da vida e tarefas recorrentes
- Cronômetro com um toque, um ativo por vez, visível na notificação e na tela bloqueada do Android
- Prioridades calculadas por importância, prazo e tempo estimado, com aviso de "cabe no dia"
- Agenda de compromissos ao lado das tarefas
- Relatórios por dia, semana e mês, comparando tempo estimado e real

[▶️ Baixar na Google Play](https://play.google.com/store/apps/details?id=br.com.tekton.meutempo) · [💻 Código](https://github.com/leandrorochaadm/meu-tempo-app)

### 🧠 Flashcards Dev Sênior

Cartões de estudo com repetição espaçada para preparar entrevista de Flutter sênior, funcionando offline e sem backend.

| Linguagem | Gerenciador de estado | Arquitetura |
|---|---|---|
| Dart · Flutter Web (PWA offline) | ValueNotifier | MVVM |

**Banco de dados:** Sembast sobre IndexedDB, no próprio navegador<br>
**Tecnologias:** FSRS · get_it · Freezed · Cloudflare Workers<br>
**Testes:** unitários, de widget e golden

**Principais features**
- Resposta escondida e autoavaliação em 4 níveis
- Agendamento FSRS, que traz cada cartão de volta na hora certa e aperta os intervalos perto do prazo
- Importação de cartões por Markdown, liberados aos poucos
- Sessões em rounds de 5 minutos e simulado de entrevista
- Painel de avanço por assunto e backup em arquivo

[▶️ Abrir o app](https://flashcard-dev-senior.tektonsoftwares.workers.dev/) · [💻 Código](https://github.com/leandrorochaadm/flashcard-dev-senior)

### 🧩 tekton_core

Kit de widgets e formatadores compartilhado entre os meus apps Flutter, para não reescrever o mesmo campo em cada projeto.

| Linguagem | Gerenciador de estado | Arquitetura |
|---|---|---|
| Dart · Flutter | — | Package reutilizável |

**Tecnologias:** intl<br>
**Testes:** unitários e de widget

**Principais features**
- `AppTextField` com botão de limpar, rótulo flutuante e erro na própria linha
- Campos prontos para moeda (`R$ 1.000,00`), peso, comprimento e volume
- Máscara no padrão brasileiro a partir da menor unidade da grandeza

[💻 Código](https://github.com/leandrorochaadm/tekton_core)

---

## Outros projetos

### 🗺️ Municípios do Brasil

<img align="right" width="160" src="https://raw.githubusercontent.com/leandrorochaadm/search_cities/main/assets/2.jpeg" alt="Seleção de estado no app Municípios do Brasil">

Lista os municípios de cada estado com os dados oficiais do IBGE.

| Linguagem | Gerenciador de estado | Arquitetura |
|---|---|---|
| Dart · Flutter | BLoC | Clean Architecture |

**Tecnologias:** Dio · dartz · API do IBGE · Mocktail · bloc_test<br>
**Testes:** unitários (incluindo os BLoCs, com bloc_test)

**Principais features**
- Seleção de estado em ordem alfabética
- Lista de municípios do estado escolhido
- Detalhes do município: código do IBGE, microrregião e mesorregião

[💻 Código](https://github.com/leandrorochaadm/search_cities)

<br clear="right">

### ✅ Gerenciador de Tarefas

Lista de tarefas simples, que funciona sem internet.

| Linguagem | Gerenciador de estado | Arquitetura |
|---|---|---|
| Dart · Flutter | ValueNotifier | Clean Architecture |

**Banco de dados:** SharedPreferences, no aparelho<br>
**Tecnologias:** get_it

**Principais features**
- Criar, editar e excluir tarefas
- Marcar tarefa como concluída

[💻 Código](https://github.com/leandrorochaadm/gerenciador_tarefas)
