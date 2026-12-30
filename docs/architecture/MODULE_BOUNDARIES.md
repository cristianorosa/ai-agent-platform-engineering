# Module Boundaries

## Regras de dependência
- `domain` não depende de frameworks, banco ou transporte.
- `application` depende de domain e ports.
- `infrastructure` implementa ports.
- `api` adapta HTTP para application.
- `runtime` consome contratos do node SDK e ports de persistência/eventos.
- Provider adapters não definem semântica de workflow.
- Frontend não envia objetos internos React Flow como contrato de domínio.

## Ports
WorkflowRepository, ExecutionRepository, CheckpointRepository, EventPublisher, CredentialResolver, LlmProvider, ToolInvoker, Clock, IdGenerator.

## Proibição
Dependência circular entre crates. Alteração em contrato compartilhado requer ADR e contract tests.
