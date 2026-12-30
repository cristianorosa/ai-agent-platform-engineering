# Execution Event Contract

Envelope:
- `event_id`: UUID.
- `tenant_id`, `execution_id`, `workflow_version_id`.
- `sequence`: monotonic per execution.
- `event_type`.
- `occurred_at`.
- `node_id` e `node_run_id` quando aplicável.
- `payload` redacted conforme policy.
- `schema_version`.

Eventos mínimos: execution.queued, execution.started, node.started, node.output, node.retry_scheduled, node.paused, approval.requested, approval.decided, node.completed, node.failed, execution.completed, execution.failed, execution.cancelled.

SSE deve suportar `Last-Event-ID` ou cursor equivalente. Cliente pode reconectar e receber replay dentro da janela de retenção.
