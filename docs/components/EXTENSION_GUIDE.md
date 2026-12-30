# Extension Development Guide

Um componente deve declarar identidade/versionamento, portas tipadas, config schema, capabilities e executor. Deve possuir testes de validação, execução, timeout, cancelamento, erro e redaction. Extensões externas não recebem acesso implícito ao host; usar WASM sandbox com capabilities mínimas. Registrar compatibilidade de versão do Node SDK.
