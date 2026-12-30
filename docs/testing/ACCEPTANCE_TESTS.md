# Critical Acceptance Scenarios

1. Instalação limpa: compose sobe, migrations aplicam, health checks ficam healthy.
2. Tenant isolation: usuário A não lê/edita execução, workflow, documento ou segredo de tenant B.
3. Workflow: criar, validar, publicar e executar versão imutável.
4. Parallel DAG: dois nós independentes executam concorrentemente e merge aguarda ambos.
5. Retry: falha transitória repete com backoff; erro permanente não repete.
6. Recovery: worker é terminado após output persistido; novo worker retoma sem reexecutar side effect confirmado.
7. HITL: execução pausa, serviço reinicia, usuário autorizado aprova uma vez, execução continua.
8. SSE: cliente desconecta, reconecta com cursor e recebe eventos posteriores sem duplicação lógica.
9. LLM: provedor indisponível produz erro normalizado e redacted.
10. HTTP SSRF: destinos privados/metadata/redirect malicioso são bloqueados.
11. RAG: busca retorna apenas chunks do tenant atual.
12. Backup restore: restaurar em ambiente limpo e executar smoke test.
