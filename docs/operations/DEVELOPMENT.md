# Development Environment

## Pré-requisitos
Git, Rust toolchain estável fixada em `rust-toolchain.toml`, Node LTS fixado no `.nvmrc`/Volta, pnpm, Docker Engine e Docker Compose.

## Fluxo
1. Copiar `.env.example` para `.env`.
2. Nunca preencher `.env` com credenciais reais compartilhadas.
3. `docker compose -f deploy/compose/docker-compose.dev.yml up -d`.
4. Rodar migrations.
5. Iniciar backend e frontend.
6. Executar checks e testes.

## Qualidade
Rust: `cargo fmt --check`, `cargo clippy --workspace --all-targets -- -D warnings`, `cargo test --workspace`.
Frontend: `pnpm lint`, `pnpm test`, `pnpm build`.
