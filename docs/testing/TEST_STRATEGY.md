# Test Strategy

## Pirâmide
Unit tests para domínio e runtime; integration tests para DB/API/providers; contract tests para JSON/OpenAPI; E2E com Playwright; load/soak com k6; security tests com SAST/DAST e casos adversariais.

## Regras
- CI não depende de chaves externas.
- Testes reais de provedores são opt-in, isolados e com budget.
- Testes de crash recovery usam fault injection e restart de worker.
- Testes multi-tenant tentam acesso cruzado deliberadamente.
- Testes de SSRF cobrem IPv4/IPv6, DNS, redirects e metadata.
- Cobertura é sinal, não prova de qualidade.
- Meta inicial: 80% em domain/runtime e todos os caminhos críticos cobertos.
