# Node Contract

Cada nó declara:
- `type_id`, `version`, `display_name`, `category`, `description`.
- `inputs[]` e `outputs[]` com tipo, cardinalidade e required.
- `config_schema`.
- capabilities: streaming, cancellable, retryable, side_effecting, deterministic.
- executor associado.

## Execução
Executor recebe NodeContext e NodeInput; retorna NodeOutput ou NodeError.
Contexto inclui execution_id, node_run_id, tenant_id, deadline, cancellation token, budget, logger e event sink. Não expõe filesystem ou segredos brutos por padrão.

## Regras
- Output validado antes de persistir.
- Segredos são referências resolvidas por CredentialResolver.
- Side effects declarados.
- Idempotency key propagada quando suportada.
- Timeout e cancelamento cooperativo.
