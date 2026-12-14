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
ifdef LANGUAGE
	$(RUNNER) verify --language $(LANGUAGE)
else
	$(RUNNER) verify
endif

bench: build
ifdef LANGUAGE
	$(RUNNER) bench --language $(LANGUAGE) --runs $(RUNS) --profile $(PROFILE) --output $(OUTPUT)
else
	$(RUNNER) bench --runs $(RUNS) --profile $(PROFILE) --output $(OUTPUT)
endif
