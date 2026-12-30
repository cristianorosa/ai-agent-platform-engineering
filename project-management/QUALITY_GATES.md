# Quality Gates

## Gate G0 — Engineering baseline
- Repo layout, toolchains e contratos aprovados.
- ADRs iniciais e threat model.
- CI de formatação/lint/build mínimo.

## Gate G1 — Foundation
- Docker Compose inicia em instalação limpa.
- PostgreSQL migrations aplicadas.
- Login, sessão, RBAC e tenant isolation testados.

## Gate G2 — Workflow
- Workflow CRUD, validação, import/export e publicação.
- Versões publicadas imutáveis.
- Schema contract tests.

## Gate G3 — Runtime
- DAG linear e paralelo.
- Limites, retries, timeout e cancelamento.
- Crash recovery comprovado por teste que reinicia worker.

## Gate G4 — Builder
- Usuário constrói e salva fluxo visualmente.
- Portas tipadas e validação visual.
- Undo/redo e estado dirty.

## Gate G5 — Integrations
- OpenAI e Anthropic; Gemini/Ollama conforme matriz de release.
- HTTP protegido contra SSRF.
- MCP com allowlist e auditoria.
- Testes reais são opt-in e nunca dependem de credenciais em CI.

## Gate G6 — Advanced control
- Branching, loop, iterator e Human-in-the-loop.
- Limites de iteração.
- Pausa/resume idempotentes.

## Gate G7 — Observability
- Trace por execução, spans por operações.
- SSE reconnect/replay.
- Inputs/outputs redacted.
- Tokens e custo estimado.

## Gate G8 — Knowledge
- Ingestão, chunking, embeddings e retrieval.
- Isolamento tenant.
- Exclusão e retenção.

## Gate G9 — Security
- Vault, key rotation, RBAC, SSRF, sandbox e auditoria.
- Zero Critical/High sem mitigação formal.
- Threat model atualizado.

## Gate G10 — Operations
- Imagens de produção.
- Backup/restore e upgrade testados.
- Health checks e graceful shutdown.
- Configuração sem segredos versionados.

## Gate G11 — Final acceptance
- AC-001 a AC-028 rastreados.
- E2E, load, soak, security e recovery aprovados.
- Documentação e SBOM.
- Release reproduzível.

## Regras gerais
Falha em gate bloqueia avanço dependente. Waiver exige risco, impacto, mitigação, responsável e aprovação explícita do proprietário.
