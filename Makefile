.PHONY: help dev-up dev-down check test e2e build fmt lint
help:
	@echo "Targets: dev-up dev-down check test e2e build fmt lint"
dev-up:
	docker compose -f deploy/compose/docker-compose.dev.yml up -d --build
dev-down:
	docker compose -f deploy/compose/docker-compose.dev.yml down
fmt:
	cargo fmt --all -- --check
lint:
	cargo clippy --workspace --all-targets -- -D warnings
check: fmt lint
	cargo check --workspace --all-targets
test:
	cargo test --workspace
e2e:
	pnpm --dir frontend exec playwright test
build:
	cargo build --workspace --release
