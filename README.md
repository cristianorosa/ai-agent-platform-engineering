# AI Agent Platform — Engineering Execution Pack

Pacote mestre de engenharia para construir uma plataforma visual de orquestração, execução e observabilidade de agentes de IA, com runtime próprio em Rust.

## Objetivo
Entregar um produto funcional, testável, seguro, documentado e distribuível. Este repositório transforma o briefing aprovado em contratos, decisões arquiteturais, tarefas para agentes, critérios de aceitação e instruções operacionais.

## Princípios mandatórios
1. O runtime é propriedade da plataforma e independente de frameworks de IA.
2. Checkpointing, idempotência e recuperação são fundamentos desde a primeira versão.
3. Extensibilidade por contratos: nós, provedores e ferramentas.
4. React Flow é uma camada visual; o contrato semântico do workflow é independente.
5. Nenhuma funcionalidade declarada como pronta pode ser apenas simulada.
6. Todas as tarefas terminam com testes, documentação e evidências.
7. Segurança, multi-tenancy e observabilidade são requisitos transversais.

## Estado inicial
Este pacote define o plano e o baseline de engenharia. O status inicial de todas as tarefas é `TODO`. Nenhuma implementação de produto é declarada como concluída.

## Começar
1. Leia `project-management/MASTER_PLAN.md`.
2. Leia `project-management/AGENT_OPERATING_MODEL.md`.
3. Leia `docs/architecture/DECISIONS.md` e os ADRs.
4. Configure o ambiente conforme `docs/operations/DEVELOPMENT.md`.
5. Importe `project-management/tasks/TASK_INDEX.md` para o seu sistema de gestão.
6. Execute primeiro as tarefas `P0` da Fase 0.
7. Atualize `project-management/PROJECT_STATUS.json` e `project-management/PROJECT_STATUS.md` ao concluir cada tarefa.

## Comandos planejados
```bash
make help
make dev-up
make check
make test
make e2e
make build
```
Os comandos serão implementados na Fase 0/1. Até lá, consulte os comandos reais de cada workspace.

## Estrutura
- `backend/`: workspace Rust e aplicações.
- `frontend/`: aplicação React.
- `contracts/`: schemas versionados e exemplos.
- `database/`: migrations, seeds e diagramas.
- `deploy/`: Docker, Compose, Kubernetes e scripts.
- `docs/`: documentação normativa e guias.
- `project-management/`: agentes, tarefas, dependências, gates e status.
- `tests/`: testes de integração, E2E, segurança e carga.
- `examples/`: workflows demonstrativos.
- `dashboard/`: painel HTML estático para acompanhar o projeto.

## Política de conclusão
Uma tarefa só pode ser marcada `DONE` quando os critérios de aceitação forem satisfeitos e houver evidência reproduzível. Ver `project-management/QUALITY_GATES.md`.

## Observação
Durante a revisão posterior, identifiquei uma dependência circular entre duas tarefas de integração e segurança. A correção dessa dependência não foi aplicada ao arquivo final.

## Licença
A definir pelo proprietário do produto antes da primeira distribuição pública. Não presumir licença permissiva.
