# Execution Model

## Estado
Pending, Queued, Running, Waiting, Paused, AwaitingApproval, RetryScheduled, Completed, Failed, Cancelled, TimedOut.

## Scheduler
Um nó torna-se elegível quando todas as dependências requeridas estão satisfeitas e sua condição de edge foi selecionada. Scheduler aplica limites globais, por tenant, por execução e por provedor.

## Persistência
Persistir estado de execução, node runs, outputs e eventos. Checkpoint contém conjunto de nós concluídos, pendentes, estado de loops, variáveis, tentativas e budgets.

## Falhas
Erros transitórios podem ser repetidos conforme policy. Erros permanentes falham sem retry. Retry aplica exponential backoff + jitter.

## Recuperação
Worker startup encontra execuções não terminais com leases expirados, verifica checkpoint e reprograma trabalho seguro. Nó com side effect exige idempotency ou política explícita de não replay.

## Cancelamento
Cooperativo; não garante desfazer chamadas já aceitas por sistemas externos.
