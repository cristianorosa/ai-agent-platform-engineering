# Contracts

Schemas em `schemas/` são normativos. Exemplos em `workflow/` e `events/` são ilustrativos. Todo contrato precisa de `schema_version`. Mudança incompatível exige nova versão e migração. Gerar tipos Rust/TypeScript a partir da fonte normativa ou validar ambos contra JSON Schema para evitar drift.
