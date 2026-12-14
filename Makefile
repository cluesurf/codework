.PHONY: build test verify bench install\:languages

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

install\:languages:
	sh task/install.sh $(if $(NAME),--name $(NAME)) $(if $(LANGUAGE),--language $(LANGUAGE)) $(if $(FAMILY),--family $(FAMILY)) $(if $(filter-out 0 false,$(ALL)),--all) $(if $(filter-out 0 false,$(CHECK)),--check) $(if $(filter-out 0 false,$(LIST)),--list) $(if $(filter-out 0 false,$(DRY_RUN)),--dry-run) $(if $(filter-out 0 false,$(YES)),--yes) $(if $(MANAGER),--manager $(MANAGER)) $(ARGS)
