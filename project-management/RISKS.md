# Risk Register

| ID | Risco | Severidade | Mitigação | Owner |
|---|---|---|---|---|
| R-01 | Runtime inconsistente após crash | Crítica | Checkpoint transacional e fault injection | AG-04 |
| R-02 | Efeito externo duplicado | Crítica | Idempotency key, dedup e política de replay | AG-04 |
| R-03 | Tenant data leakage | Crítica | Authorization + RLS defense-in-depth + tests | AG-11 |
| R-04 | SSRF via HTTP/MCP | Crítica | Egress policy, DNS/redirect validation | AG-11 |
| R-05 | Credential leakage | Crítica | Envelope encryption, redaction, KMS | AG-11 |
| R-06 | Tool prompt injection | Alta | Tool authorization, data boundaries, approvals | AG-11 |
| R-07 | Provider API drift | Alta | Adapters, capability matrix, contract tests | AG-05 |
| R-08 | Event/trace data explosion | Alta | Retention, partitioning, sampling policy | AG-10 |
| R-09 | Scheduler starvation | Alta | Fair scheduling, quotas, load tests | AG-04 |
| R-10 | RAG cross-tenant retrieval | Crítica | Mandatory tenant filters and adversarial tests | AG-07 |
| R-11 | Unsupported embedded deployment | Média | Separate deployment profiles and smoke tests | AG-12 |
| R-12 | Framework lock-in | Média | Platform-owned contracts and adapters | AG-01 |
