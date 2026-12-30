# Threat Model

## Ativos
Credenciais, prompts, documentos, outputs, traces, dados de tenant, integridade de workflow e disponibilidade do runtime.

## Atores
Usuário autenticado malicioso, usuário de outro tenant, operador comprometido, servidor MCP malicioso, conteúdo documental adversarial, provedor externo comprometido.

## Trust boundaries
Browser/API; API/DB; runtime/provider; runtime/tool/MCP; ingestion/document parser; worker/extension sandbox; tenant/tenant.

## Ameaças principais
SSRF, prompt injection, tool abuse, credential theft, cross-tenant access, unsafe deserialization, resource exhaustion, event flooding, malicious document, replay/duplicate side effects.

## Controles
Authorization, tenant scoping, egress controls, sandbox, budgets, redaction, audit, schema validation, idempotency, rate limiting, dependency scanning, incident response.

## Processo
Atualizar threat model a cada nova classe de integração ou capacidade de execução.
