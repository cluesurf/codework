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
	node task/run.ts --language $(LANGUAGE) --profile verify
else
	node task/run.ts --profile verify
endif

bench: build
ifdef LANGUAGE
	node task/run.ts --language $(LANGUAGE) --runs $(RUNS) --profile $(PROFILE) --output $(OUTPUT)
else
	node task/run.ts --runs $(RUNS) --profile $(PROFILE) --output $(OUTPUT)
endif
