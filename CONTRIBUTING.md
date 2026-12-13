# Contribuindo com o WorktreeSpace

Obrigado pelo interesse! Contribuições são bem-vindas.

## Como começar

1. Faça um fork do repositório e clone o seu fork.
2. Crie uma branch descritiva: `git checkout -b feat/minha-melhoria`.
3. Abra `index.html` no navegador (sem build) ou sirva a pasta: `npx serve .`.
4. Para os bancos locais: copie `.env.example` para `.env` e rode `docker compose up -d`.
5. Faça commits seguindo [Conventional Commits](https://www.conventionalcommits.org/pt-br/): `feat:`, `fix:`, `docs:`, `refactor:`.
6. Abra um Pull Request descrevendo o que mudou e como testou.

## Boas primeiras contribuições

- Novos sinais/cartões na auditoria preditiva.
- Melhorias de acessibilidade (foco, contraste, leitores de tela).
- Testes automatizados da lógica em `app.js`.
- Tradução da interface (EN/ES).

## Padrões

- HTML semântico, CSS sem framework, JavaScript vanilla — sem etapa de build.
- Não commite `.env` nem credenciais reais.
- Mantenha a identidade visual (verde neon sobre fundo escuro).
