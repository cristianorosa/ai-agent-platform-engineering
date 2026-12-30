# Workflow Schema v1

## Top-level
`schema_version`, `workflow_id`, `name`, `description`, `nodes[]`, `edges[]`, `settings`.

## Node
- `id`: string estável no workflow.
- `type`: identificador namespaced, ex. `ai.llm`.
- `type_version`: versão semântica do contrato do nó.
- `position`: coordenadas visuais opcionais.
- `config`: configuração validada pelo schema específico do nó.
- `metadata`: rótulos e dados não executáveis.

## Edge
- `id`, `source`, `source_handle`, `target`, `target_handle`.
- Conexões devem referenciar portas declaradas.
- Tipos devem ser compatíveis ou possuir conversão explícita.

## Settings
- `max_steps`, `timeout_ms`, `max_cost_usd`, `max_tokens`, `max_concurrency`.
- Valores são limitados por policy do tenant; o workflow não pode elevar limites além da quota.

## Imutabilidade
Draft é mutável. Published version é imutável e possui hash canônico.
