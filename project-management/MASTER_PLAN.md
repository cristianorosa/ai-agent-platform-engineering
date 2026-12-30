# Master Plan

## Objetivo de entrega
Construir e certificar a AI Agent Platform de ponta a ponta. O projeto será executado por agentes especializados sob coordenação do Orchestrator.

## Sequência de fases
| Fase | Objetivo | Gate |
|---|---|---|
| 00 | Engenharia, contratos e repositório | G0: baseline aprovado |
| 01 | Infraestrutura, identidade e tenancy | G1: instalação + login |
| 02 | Workflow Core e versionamento | G2: workflow validado/publicado |
| 03 | Runtime durável | G3: execução, retry e recovery |
| 04 | Visual Builder | G4: fluxo criado visualmente |
| 05 | Provedores LLM, HTTP e MCP | G5: integrações reais |
| 06 | Controle avançado e HITL | G6: loops e pausa/retomada |
| 07 | Observabilidade | G7: trace completo |
| 08 | RAG e memória | G8: recuperação documental |
| 09 | Segurança e governança | G9: controles verificados |
| 10 | Distribuição e operações | G10: deploy/restore |
| 11 | Certificação e release | G11: aceite final |

## Sequenciamento
Fase 00 antecede todas. Na Fase 01, backend foundation, DevOps e documentação podem trabalhar em paralelo após contratos mínimos. Workflow Core antecede Runtime. Frontend pode iniciar com schemas e mocks de contrato, mas integração real depende das APIs estáveis. Provedores dependem do contrato do Node SDK e do runtime. Observabilidade pode desenvolver event schema em paralelo ao runtime, mas a integração requer eventos reais. Segurança acompanha todas as fases e executa hardening na Fase 09.

## Regras de escopo
- Requisitos `MUST` são obrigatórios para o release.
- Requisitos `SHOULD` podem ser adiados apenas com ADR e aprovação do proprietário.
- Requisitos `MAY` são extensões.
- Nenhum agente pode alterar um contrato normativo sem abrir ADR/PR de mudança.
- O Orchestrator mantém rastreabilidade requisito → tarefa → teste → evidência.

## Marcos
M1 Foundation; M2 Executable Core; M3 Visual Product; M4 AI Platform; M5 Production Ready; M6 Final Release.

## Critério de sucesso
Todos os gates G0–G11 aprovados, AC-001–AC-028 satisfeitos e nenhum risco crítico aberto sem aceitação explícita.
