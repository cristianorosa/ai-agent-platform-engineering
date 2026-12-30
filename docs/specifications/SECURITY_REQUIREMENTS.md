# Security Requirements

- Autenticação e autorização em toda operação.
- Tenant context derivado de identidade confiável, nunca de payload livre.
- Secret references em workflows; nunca valores secretos.
- Envelope encryption AES-256-GCM; nonce único; key version; KMS boundary.
- SSRF controls: bloquear loopback, link-local, private ranges e metadata endpoints; validar DNS e cada redirect; controlar egress.
- MCP tools precisam de allowlist e grants por tenant/workflow.
- RAG query sempre tenant-scoped.
- Rhai com limites de tempo/operações/memória e sem I/O.
- Wasmtime com WASI capabilities mínimas, fuel e memória limitados.
- Redaction em logs/traces.
- Auditoria para leitura de credencial, publish, approval e alteração de policy.
- Rate limit, payload limits, quotas e timeouts.
