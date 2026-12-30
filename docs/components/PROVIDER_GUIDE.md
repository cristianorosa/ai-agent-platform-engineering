# Provider Adapter Guide

Implementar `LlmProvider` sem vazar tipos do fornecedor para o domínio. Declarar capabilities reais: streaming, tool calling, JSON schema, embeddings, usage reporting. Normalizar erros, respeitar timeout/cancelamento, redigir segredos e incluir contract tests. Preços são versionados e custos são estimativas.
