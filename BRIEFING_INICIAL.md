# BRIEFING INICIAL — AI Agent Platform

## Visão
Construir uma plataforma web para desenhar, versionar, executar, testar, depurar, governar e observar agentes e workflows de IA em um editor visual de nós e conexões.

## Proposta de valor
Unificar:
- Agent Builder visual.
- Runtime próprio em Rust, com execução concorrente e recuperável.
- Integrações de LLM, ferramentas HTTP e MCP.
- RAG e memória.
- Tracing, inspeção, métricas, tokens e custos.
- Gestão de versões, publicação, ambientes e permissões.

## Decisões mandatórias do proprietário
- Rust-first para runtime e serviços críticos.
- Runtime independente de Rig ou qualquer framework de IA.
- Checkpointing, idempotência e recuperação desde o início.
- Contratos extensíveis para nós, provedores e ferramentas.
- React + TypeScript + React Flow no frontend.
- PostgreSQL como fonte de verdade; pgvector para vetores.
- Docker Compose como caminho de instalação verificável; Kubernetes como distribuição adicional.
- Segurança por design e isolamento multi-tenant.
- Documentação como artefato obrigatório.
- Pacote executável por agentes de programação especializados.

## Escopo de produto
### Builder
Canvas infinito, zoom, pan, minimap, snap-to-grid, nós customizados, conexões tipadas, painel de propriedades, undo/redo, autosave, import/export, validação e publicação.

### Nós
Triggers: Manual/Chat, Webhook/API.
AI: LLM, Agente ReAct, Structured Output.
Knowledge: Retriever, Conversation Memory.
Control: If/Else, Switch, Loop, Iterator, Human Approval.
Tools: HTTP, MCP.
Extensões planejadas: Transform, Filter, Merge, Split, Delay, Set Variable, Error Handler.

### Runtime
Validação de grafo, scheduler, paralelismo, controle de concorrência, retries, timeout, budgets, cancelamento, checkpointing, recuperação, idempotência e execução independente do navegador.

### Observabilidade
Execution, Node Run, Trace, Span e Event; payloads conforme política; latência, tokens, custos estimados, ferramentas, falhas e tentativas. Não coletar chain-of-thought privado.

### Segurança
Autenticação, RBAC, tenant isolation, vault com envelope encryption, SSRF protection, sandbox de expressões e extensões, auditoria, redaction e quotas.

## Não objetivos do primeiro release
- Marketplace público de extensões.
- Billing comercial completo e cobrança por cartão.
- Cluster multi-região ativo-ativo.
- Garantia exactly-once para efeitos externos arbitrários.
- Execução irrestrita de código fornecido pelo usuário.

## Definição de conclusão
Todos os requisitos obrigatórios implementados, integrados e testados; instalação limpa documentada; testes críticos aprovados; backup/restore comprovados; segurança revisada; documentação completa; release reproduzível.
