# Backup and Restore Runbook

## Backup
- Executar `pg_dump` consistente.
- Copiar object storage/documentos conforme backend configurado.
- Guardar key material/KMS references separadamente e com acesso restrito.
- Criptografar e verificar integridade do backup.
- Registrar timestamp, versão da aplicação e migrations.

## Restore
- Preparar ambiente limpo compatível.
- Restaurar banco e objetos.
- Restaurar acesso às chaves via KMS/secret manager.
- Executar migrations compatíveis.
- Validar contagens, integridade e acesso.
- Executar smoke tests e verificar execuções não terminais.

## Obrigatório
Executar restore periodicamente e anexar evidência. Definir RPO/RTO por deployment; não inventar valores universais.
