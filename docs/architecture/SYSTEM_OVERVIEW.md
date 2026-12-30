# System Overview

## Arquitetura
Monólito modular em Rust com processos executáveis `server` e `worker`, separáveis no deploy. O frontend React consome API REST e SSE. PostgreSQL é a fonte de verdade. Redis é opcional para cache/rate limiting, nunca fonte única de estado recuperável.

## Bounded contexts
Identity, Workspace, Workflow, Runtime, Provider, Tooling, Knowledge, Observability, Governance e Operations.

## Fluxo de execução
1. API autentica e autoriza.
2. Execution Manager fixa workflow_version_id.
3. Runtime cria execution e contexto.
4. Scheduler resolve nós elegíveis.
5. Executor produz resultado e evento.
6. Estado/output/checkpoint são persistidos.
7. SSE entrega eventos ao dashboard.
8. Finalização é persistida.

## Garantias
- Workflow publicado imutável.
- Execução referencia versão exata.
- Estado durável no PostgreSQL.
- At-least-once possível em recuperação; idempotência necessária.
- Exactly-once não prometido para efeitos externos arbitrários.
- Navegador não é requisito para continuidade da execução.
