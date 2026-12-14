.PHONY: build test verify bench

RUNNER := tool/runner/target/release/test
RUNS ?= 5
PROFILE ?= bench
OUTPUT ?= tmp/report.json

build:
	cargo build --release --manifest-path tool/runner/Cargo.toml

test:
	cargo test --manifest-path tool/runner/Cargo.toml

verify: build
	$(RUNNER) verify $(if $(LANGUAGE),--language $(LANGUAGE)) $(if $(CONFIGURATION),--configuration $(CONFIGURATION)) $(if $(BENCHMARK),--benchmark $(BENCHMARK))

bench: build
	$(RUNNER) bench $(if $(LANGUAGE),--language $(LANGUAGE)) $(if $(CONFIGURATION),--configuration $(CONFIGURATION)) $(if $(BENCHMARK),--benchmark $(BENCHMARK)) --runs $(RUNS) --profile $(PROFILE) --output $(OUTPUT)
