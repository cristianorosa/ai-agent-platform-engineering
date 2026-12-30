# Dependency Graph

O grafo detalhado é definido pelos campos `Dependências` em cada tarefa. O Orchestrator deve validar ausência de ciclos antes de agendar agentes.

## Caminho crítico
TASK-0001 → TASK-0002/TASK-0003 → TASK-0102 → TASK-0201 → TASK-0202 → TASK-0301 → TASK-0302 → TASK-0303 → TASK-0305 → TASK-0602 → TASK-1101 → TASK-1104.

## Paralelismo permitido
- TASK-0101 e TASK-0102 podem iniciar após TASK-0001.
- TASK-0401 pode iniciar após TASK-0002, em paralelo com backend.
- TASK-0701 pode preparar schema/event pipeline em paralelo com frontend, mas integração depende de runtime.
- TASK-0801 pode iniciar após DB foundation.
- Security review acompanha todas as fases.
