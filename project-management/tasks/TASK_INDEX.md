# Task Index

| ID | Fase | Agente | Prioridade | Dependências | Título |
|---|---|---|---|---|---|
| TASK-0001 | PH-00 | AG-01 | P0 | — | Baseline do monorepo e padrões |
| TASK-0002 | PH-00 | AG-01 | P0 | TASK-0001 | Contratos JSON Schema v1 |
| TASK-0003 | PH-00 | AG-01 | P0 | TASK-0001 | ADR e threat model inicial |
| TASK-0101 | PH-01 | AG-02 | P0 | TASK-0001 | Axum server e configuração |
| TASK-0102 | PH-01 | AG-02 | P0 | TASK-0001 | PostgreSQL e migrations |
| TASK-0103 | PH-01 | AG-02 | P0 | TASK-0002, TASK-0102 | Identity, workspace e RBAC |
| TASK-0104 | PH-01 | AG-12 | P0 | TASK-0101, TASK-0102 | Docker Compose de desenvolvimento |
| TASK-0201 | PH-02 | AG-02 | P0 | TASK-0002, TASK-0102 | Workflow domain e storage |
| TASK-0202 | PH-02 | AG-03 | P0 | TASK-0002, TASK-0201 | Graph validator |
| TASK-0203 | PH-02 | AG-02 | P1 | TASK-0201, TASK-0202 | Workflow publish/import/export |
| TASK-0301 | PH-03 | AG-04 | P0 | TASK-0002, TASK-0202 | Node SDK e registry |
| TASK-0302 | PH-03 | AG-04 | P0 | TASK-0301, TASK-0102 | Execution state machine |
| TASK-0303 | PH-03 | AG-04 | P0 | TASK-0302 | Scheduler e DAG executor |
| TASK-0304 | PH-03 | AG-04 | P0 | TASK-0303 | Retry, timeout, budgets e cancel |
| TASK-0305 | PH-03 | AG-04 | P0 | TASK-0303, TASK-0302 | Checkpoint e crash recovery |
| TASK-0401 | PH-04 | AG-08 | P0 | TASK-0002 | Frontend foundation |
| TASK-0402 | PH-04 | AG-08 | P0 | TASK-0401, TASK-0202 | Canvas e node catalog |
| TASK-0403 | PH-04 | AG-08 | P1 | TASK-0402, TASK-0203 | Properties, autosave e version UI |
| TASK-0501 | PH-05 | AG-05 | P0 | TASK-0301, TASK-0303 | Provider abstraction e OpenAI |
| TASK-0502 | PH-05 | AG-05 | P1 | TASK-0501 | Anthropic, Gemini e Ollama |
| TASK-0503 | PH-05 | AG-05 | P0 | TASK-0301, TASK-0010 | HTTP tool com SSRF controls |
| TASK-0504 | PH-05 | AG-06 | P1 | TASK-0301, TASK-0010 | MCP client e tool policy |
| TASK-0601 | PH-06 | AG-04 | P0 | TASK-0303, TASK-0202 | Branching e loop nodes |
| TASK-0602 | PH-06 | AG-04 | P0 | TASK-0305, TASK-0103 | Human approval e resume |
| TASK-0701 | PH-07 | AG-10 | P0 | TASK-0302, TASK-0101 | Event model e SSE |
| TASK-0702 | PH-07 | AG-10 | P1 | TASK-0701, TASK-0402 | Trace inspector e métricas |
| TASK-0801 | PH-08 | AG-07 | P1 | TASK-0102 | Document ingestion pipeline |
| TASK-0802 | PH-08 | AG-07 | P1 | TASK-0801, TASK-0501 | Embeddings, pgvector e retriever |
| TASK-0803 | PH-08 | AG-07 | P1 | TASK-0102, TASK-0301 | Conversation and persistent memory |
| TASK-0901 | PH-09 | AG-11 | P0 | TASK-0102, TASK-0103 | Credential vault e key rotation |
| TASK-0902 | PH-09 | AG-11 | P0 | TASK-0301, TASK-0503 | Sandbox e security hardening |
| TASK-1001 | PH-10 | AG-12 | P1 | TASK-0401, TASK-0104 | Production containers e embedded assets |
| TASK-1002 | PH-10 | AG-12 | P0 | TASK-0102, TASK-0305 | Backup, restore e upgrade |
| TASK-1003 | PH-10 | AG-12 | P2 | TASK-1001 | Kubernetes Helm deployment |
| TASK-1101 | PH-11 | AG-13 | P0 | TASK-0403, TASK-0501, TASK-0701 | E2E critical journeys |
| TASK-1102 | PH-11 | AG-14 | P0 | TASK-0305, TASK-0702 | Load, soak and recovery suite |
| TASK-1103 | PH-11 | AG-11 | P0 | TASK-0901, TASK-0902 | Security verification |
| TASK-1104 | PH-11 | AG-16 | P0 | TASK-1002, TASK-1101, TASK-1102, TASK-1103 | Docs and release certification |