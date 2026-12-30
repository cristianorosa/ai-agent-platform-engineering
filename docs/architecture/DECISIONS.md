# Architecture Decisions — Baseline

1. Monólito modular inicialmente; processos server/worker podem ser escalados separadamente.
2. Runtime próprio; petgraph auxilia análise, não executa workflow.
3. Workflow schema independente do React Flow.
4. PostgreSQL é fonte de verdade para estado durável.
5. Redis é opcional e não contém único exemplar de checkpoint.
6. Rig é adaptador opcional; não é domínio nem runtime.
7. Eventos duráveis alimentam SSE; SSE não é mecanismo de persistência.
8. Execução é recuperável e idempotente quando possível; não se promete exactly-once universal.
9. Rhai para expressão limitada; Wasmtime para extensões WASM isoladas.
10. Vault usa envelope encryption; master key externa ao banco.
11. Single-binary é perfil de distribuição, não arquitetura obrigatória.
12. RAG exige filtro de tenant em todas as consultas.
