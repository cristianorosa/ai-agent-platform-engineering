# API Conventions

- Prefix `/api/v1`.
- JSON UTF-8.
- OpenAPI é fonte normativa.
- Erro padronizado: `code`, `message`, `request_id`, `details` (sem dados secretos).
- Cursor pagination.
- Idempotency-Key em operações críticas.
- Auth por sessão para UI e API key/OAuth conforme integração.
- Tenant context derivado de membership autenticada.
- Rate limits documentados com headers.
- SSE usa cursor e eventos versionados.
