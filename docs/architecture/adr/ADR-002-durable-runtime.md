# ADR-002: Runtime durável e recuperação

- Status: Accepted
- Decisão: persistir transições, outputs e checkpoints; executar tarefas com identificadores e deduplicação.
- Consequência: semântica de recuperação at-least-once em pontos de falha; efeitos externos precisam de idempotência ou política de compensação.
- Não alegar exactly-once universal.
