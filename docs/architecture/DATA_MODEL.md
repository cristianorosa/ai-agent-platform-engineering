# Data Model

## Entidades
Tenant/Organization, Workspace, User, Membership, Role, Workflow, WorkflowVersion, NodeRun, Execution, Checkpoint, ExecutionEvent, Trace, Span, Credential, ProviderConfig, KnowledgeBase, Document, Chunk, Conversation, Message, ApprovalRequest, AuditLog, UsageRecord.

## Regras
- Entidades tenant-owned incluem tenant_id.
- WorkflowVersion publicada é imutável.
- Execution fixa workflow_version_id.
- NodeRun identifica attempt e node_id.
- Eventos possuem sequência por execução.
- Payloads grandes podem ser externalizados para object storage com referência e política de retenção.
- Índices para tenant_id + created_at/status; particionar eventos quando métricas justificarem.
- RLS é defesa adicional, não substitui autorização de aplicação.
