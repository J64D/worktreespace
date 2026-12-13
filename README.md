# Worktree

[![CI/CD](https://github.com/J64D/worktreespace/actions/workflows/ci-cd.yml/badge.svg)](https://github.com/J64D/worktreespace/actions/workflows/ci-cd.yml)

Ambiente inicial de gestão de projetos com painel executivo, acompanhamento de entregas e uma área de auditoria preditiva. A interface abre diretamente em `index.html`; não exige etapa de build.

## O que está pronto

- Visão geral com indicadores, projetos, atividade e entregas.
- Cadastro de projetos, busca, filtros e exportação CSV.
- Área de auditoria com sinais ilustrativos e espaço para previsões da API.
- Conector configurável para a API que você desenvolveu.
- PostgreSQL e MongoDB locais via Docker Compose, com volumes persistentes.

## Executar os bancos

1. Copie `.env.example` para `.env` e ajuste as credenciais locais.
2. Inicie os serviços: `docker compose up -d`.
3. Acompanhe os serviços: `docker compose ps`.
4. Os dados ficam nos volumes `postgres_data` e `mongo_data`. Os scripts de inicialização do PostgreSQL são executados apenas quando o volume é criado pela primeira vez.

O PostgreSQL mantém os dados relacionais de projetos, tarefas e achados de auditoria. O MongoDB fica disponível para a sua API armazenar documentos de evidência, snapshots de análise e trilhas de eventos com formatos variáveis. A API é responsável por persistir e sincronizar os dados; a página não acessa os bancos diretamente.

## Conectar sua API

Na interface, abra **Configurações**, informe a URL base e salve. O conector espera estes endpoints:

| Método | Endpoint | Uso |
| --- | --- | --- |
| `GET` | `/api/projects` | Retorna a lista de projetos |
| `POST` | `/api/projects` | Cria um projeto |
| `GET` | `/api/audit/predictions` | Retorna os sinais preditivos |

Formato mínimo de projeto: `{ "id": "...", "name": "...", "description": "...", "progress": 50, "status": "Em andamento", "owners": ["Nome"], "due": "2026-10-18", "health": "Saudável" }`.

Formato mínimo de sinal: `{ "title": "...", "project": "...", "detail": "...", "probability": 78, "level": "Alto", "action": "Revisar cronograma" }`.

As respostas podem ser arrays JSON. Se a sua API usa outro formato, ajuste a camada `syncFromApi` em `app.js` ao seu contrato. Para autenticação, o campo opcional **Cabeçalho de autenticação** é enviado como `Authorization`; o valor fica apenas na sessão atual do navegador. Configure CORS na sua API para permitir a origem da interface. Em produção, sirva esta página por HTTPS e mantenha credenciais de banco exclusivamente no servidor.

## Auditoria preditiva

Os alertas pré-carregados são exemplos estáticos para demonstrar a interface; as probabilidades não foram calculadas a partir de dados reais. Para previsões reais, implemente `/api/audit/predictions` na sua API usando histórico de tarefas, variação de progresso, dependências e capacidade da equipe. Grave os dados operacionais relacionais no PostgreSQL e evidências ou snapshots flexíveis no MongoDB conforme a necessidade do modelo. Mostre fatores e período de referência junto a cada previsão para que a equipe consiga revisar o resultado.

## Persistência da demonstração

Sem API conectada, projetos novos e alterações do navegador ficam em `localStorage` e não são compartilhados entre pessoas. Os dados de exemplo são apenas conteúdo de demonstração. A tela não implementa autenticação, permissões de equipe, execução de modelo preditivo ou escrita direta nos bancos.
