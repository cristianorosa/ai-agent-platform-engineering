# Release Plan

## Release channels
- `dev`: integração contínua.
- `preview`: validação integrada.
- `rc`: candidato com freeze de features.
- `stable`: release aprovada.

## Checklist
- [ ] Todos os gates G0–G11 aprovados.
- [ ] Acceptance matrix sem pendências obrigatórias.
- [ ] Changelog e release notes.
- [ ] Versionamento SemVer.
- [ ] SBOM gerado.
- [ ] Imagens identificadas por digest.
- [ ] Artefatos assinados.
- [ ] Scans de segurança anexados.
- [ ] Backup/restore executado.
- [ ] Upgrade testado a partir da versão anterior.
- [ ] Runbooks publicados.
- [ ] Rollback testado.
- [ ] Nenhum segredo nos artefatos.
