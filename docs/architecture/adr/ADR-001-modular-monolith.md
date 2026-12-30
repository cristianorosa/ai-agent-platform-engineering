# ADR-001: Monólito modular com workers separáveis

- Status: Accepted
- Contexto: reduzir custo operacional inicial sem bloquear escala.
- Decisão: workspace Rust modular; `server` e `worker` são binários/processos separáveis.
- Consequências: contratos internos claros; menor overhead operacional; limites de módulos rigorosos.
- Rejeitado: microsserviços desde o primeiro commit, devido ao custo de distribuição e observabilidade.
