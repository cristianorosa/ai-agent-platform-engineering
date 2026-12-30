# Docker Operations

Perfis:
- dev: hot reload e ferramentas de desenvolvimento.
- production: imagens multi-stage, usuário não-root, filesystem read-only quando possível.
- single-binary: assets frontend embutidos no servidor.
- distributed: API e workers independentes.

Todo container deve ter healthcheck, limites de recursos, graceful shutdown e logs estruturados. Persistência do PostgreSQL em volume. Não embutir segredos em imagem.
