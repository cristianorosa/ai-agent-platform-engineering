# Agent Operating Model

## Hierarquia
AG-00 Orchestrator coordena. AG-01 Architect governa arquitetura/contratos. Leads especializados executam tarefas isoladas. AG-16 Release Manager integra e prepara release.

## Agentes
| ID | Papel | Área |
|---|---|---|
| AG-00 | Orchestrator | Planejamento, dependências, status |
| AG-01 | Architect | ADRs, contratos, limites de módulos |
| AG-02 | Backend Core | Domínio, API, auth, persistência |
| AG-03 | Graph Engineer | Grafo, validação e tipos |
| AG-04 | Runtime Engineer | Scheduler, checkpoints, execução |
| AG-05 | AI Integration | LLM, provedores e structured output |
| AG-06 | MCP Engineer | Cliente MCP e políticas |
| AG-07 | RAG Engineer | Ingestão, embeddings, retrieval, memória |
| AG-08 | Frontend Builder | Canvas, catálogo e editor |
| AG-09 | Frontend Product | Dashboard, administração e UX |
| AG-10 | Observability Engineer | Eventos, traces, métricas |
| AG-11 | Security Engineer | Threat model, vault, sandbox, hardening |
| AG-12 | DevOps Engineer | Containers, CI/CD, Kubernetes |
| AG-13 | QA Automation | Testes automatizados e E2E |
| AG-14 | Performance Engineer | Benchmarks e profiling |
| AG-15 | Documentation Engineer | Guias e referência |
| AG-16 | Release Manager | Integração, release e evidências |

## Regras de execução
1. Cada tarefa tem um único responsável primário.
2. Agentes trabalham em branch/worktree isolada.
3. Arquivos compartilhados exigem coordenação do AG-01.
4. Antes de implementar, verificar dependências e contratos.
5. Não introduzir dependência sem justificativa, licença e avaliação de manutenção.
6. Não esconder warnings, ignorar testes ou reduzir cobertura para passar gate.
7. Não substituir código de produção por mocks.
8. Mocks são permitidos em testes e precisam representar falhas e latências realistas.
9. Segredos reais nunca entram no repositório, fixtures ou logs.
10. Cada PR contém resumo, decisões, testes executados, riscos e evidências.

## Protocolo de tarefa
`TODO → READY → IN_PROGRESS → REVIEW → BLOCKED/DONE`.
BLOCKED exige motivo, responsável pela dependência e ação para desbloqueio.

## Relatório de agente
Ao terminar, o agente informa: arquivos alterados; decisões; comandos executados; resultados; cobertura; limitações; riscos; evidências; status recomendado. O status só muda para DONE após aprovação do gate.

## Proibição
É proibido declarar “funcional” com base apenas em compilação, screenshot, mock ou teste unitário isolado.
