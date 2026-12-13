<p align="center">
  <img src="assets/banner.jpg" alt="WorktreeSpace — Gestão e Análise de Risco" width="100%" />
</p>

<h1 align="center">WorktreeSpace</h1>

<p align="center">
  <strong>Gestão de projetos com auditoria preditiva</strong> — saúde do portfólio, riscos de prazo e capacidade da equipe em um painel só.
</p>

<p align="center">
  <a href="https://github.com/J64D/worktreespace/actions/workflows/ci-cd.yml"><img src="https://github.com/J64D/worktreespace/actions/workflows/ci-cd.yml/badge.svg" alt="CI/CD" /></a>
  <img src="https://img.shields.io/badge/HTML5-sem%20build-E34F26?logo=html5&logoColor=white" alt="HTML5" />
  <img src="https://img.shields.io/badge/CSS3-redesign%20pr%C3%B3prio-1572B6?logo=css3&logoColor=white" alt="CSS3" />
  <img src="https://img.shields.io/badge/JavaScript-vanilla-F7DF1E?logo=javascript&logoColor=black" alt="JavaScript" />
  <img src="https://img.shields.io/badge/Docker-Compose-2496ED?logo=docker&logoColor=white" alt="Docker" />
  <img src="https://img.shields.io/badge/PostgreSQL-17-4169E1?logo=postgresql&logoColor=white" alt="PostgreSQL" />
  <img src="https://img.shields.io/badge/MongoDB-8-47A248?logo=mongodb&logoColor=white" alt="MongoDB" />
  <img src="https://img.shields.io/badge/licen%C3%A7a-MIT-green" alt="MIT" />
</p>

<p align="center">
  <a href="https://j64d.github.io/worktreespace/"><strong>▶ Ver ao vivo</strong></a>
</p>

![Painel do WorktreeSpace em funcionamento](assets/screenshot.png)

## O que é

O WorktreeSpace é um painel de gestão de projetos pensado para enxergar problema **antes** dele virar atraso: além do acompanhamento clássico (projetos, progresso, prazos, responsáveis), ele tem uma área de **auditoria preditiva** que sinaliza risco de prazo, equipe no limite e queda de saúde do portfólio — com probabilidade e ação sugerida para cada alerta.

A interface é 100% estática (HTML, CSS e JavaScript vanilla, sem build) e conversa com uma API externa configurável. Os bancos locais (PostgreSQL + MongoDB) sobem com um comando via Docker Compose.

## Funcionalidades

- **Visão geral executiva** — resumo do dia, saúde do portfólio, projetos ativos, tarefas concluídas e riscos identificados.
- **Gestão de projetos** — cadastro, busca, filtros por status, progresso, responsáveis, prazos e exportação CSV.
- **Auditoria preditiva** — radar de riscos com probabilidade, nível e ação recomendada por sinal.
- **Relatórios** — consolidação de progresso por projeto.
- **Conector de API** — aponte para a sua API em Configurações; o painel sincroniza projetos e previsões.
- **Persistência local** — sem API, os dados ficam no `localStorage` do navegador (modo demonstração).
- **CI/CD** — GitHub Actions valida sintaxe, arquivos essenciais e o `docker compose config`, e publica no GitHub Pages a cada push na `main`.

## Como rodar

### Só a interface (30 segundos)

```bash
git clone https://github.com/J64D/worktreespace.git
cd worktreespace
# abra o index.html no navegador, ou sirva a pasta:
npx serve .
```

### Com os bancos locais (Docker)

```bash
cp .env.example .env   # ajuste as credenciais locais
docker compose up -d   # PostgreSQL 17 + MongoDB 8, com healthchecks
docker compose ps
```

Os dados persistem nos volumes `postgres_data` e `mongo_data`. O PostgreSQL guarda os dados relacionais (projetos, tarefas, achados de auditoria); o MongoDB fica para documentos de evidência, snapshots de análise e trilhas de eventos. A página **não** acessa os bancos diretamente — quem persiste e sincroniza é a sua API.

## Conectando sua API

Em **Configurações**, informe a URL base (e, se precisar, o cabeçalho de autenticação, enviado como `Authorization` e mantido só na sessão). O conector espera:

| Método | Endpoint | Uso |
| --- | --- | --- |
| `GET` | `/api/projects` | Lista de projetos |
| `POST` | `/api/projects` | Cria um projeto |
| `GET` | `/api/audit/predictions` | Sinais preditivos |

Projeto (mínimo): `{ "id": "...", "name": "...", "description": "...", "progress": 50, "status": "Em andamento", "owners": ["Nome"], "due": "2026-10-18", "health": "Saudável" }`

Sinal (mínimo): `{ "title": "...", "project": "...", "detail": "...", "probability": 78, "level": "Alto", "action": "Revisar cronograma" }`

As respostas podem ser arrays JSON. Formato diferente? Ajuste a camada `syncFromApi` em `app.js`. Lembre de liberar CORS na API para a origem da interface e, em produção, servir tudo por HTTPS.

> **Transparência:** os alertas pré-carregados são exemplos estáticos para demonstrar a interface — as probabilidades não vêm de dados reais. Para previsões reais, implemente `/api/audit/predictions` usando histórico de tarefas, variação de progresso, dependências e capacidade da equipe, exibindo fatores e período de referência junto a cada previsão.

## Estrutura do projeto

```
worktreespace/
├── index.html            # interface (páginas: visão geral, projetos, auditoria, relatórios)
├── styles.css            # base visual
├── redesign.css          # identidade atual (verde neon / fundo escuro)
├── app.js                # estado, renderização, filtros, conector de API
├── assets/               # logo, banner, favicon e screenshot
├── docker-compose.yml    # PostgreSQL 17 + MongoDB 8 (healthchecks + volumes)
├── infra/postgres/       # script de inicialização do banco
├── .github/workflows/    # CI/CD (checks + deploy no GitHub Pages)
├── CONTRIBUTING.md
└── LICENSE               # MIT
```

## Roadmap

- [ ] API de referência (Node.js + TypeScript) implementando o contrato acima
- [ ] Autenticação e permissões de equipe
- [ ] Modelo preditivo real sobre histórico de tarefas
- [ ] Testes automatizados da lógica do painel
- [ ] Tema claro/escuro alternável

## Contribuindo

Veja o [CONTRIBUTING.md](CONTRIBUTING.md). Issues e PRs são bem-vindos — especialmente acessibilidade, novos sinais de auditoria e testes.

## Licença

[MIT](LICENSE) © Jarod da Silva Pereira
