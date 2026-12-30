# Test Suites

- `unit/`: domain/runtime unit tests colocated or centralized.
- `integration/`: PostgreSQL/API/runtime integration.
- `e2e/`: Playwright critical journeys.
- `security/`: SSRF, tenant isolation, authz, injection and sandbox tests.
- `performance/`: k6 and benchmark workloads.

CI must run deterministic suites without external provider credentials. Real provider tests are opt-in with explicit budget and isolated credentials.
