CODE_MK ?= code.mk
BUILD_DIR ?= .

.PHONY: test
test:
	@set -eu; \
	WORK="$(BUILD_DIR)/dag-run"; \
	mkdir -p "$$WORK/src" "$$WORK/tests"; \
	printf 'int main(void) { return 0; }\n' > "$$WORK/src/main.c"; \
	printf '#define VERSION "1.0.0"\n' > "$$WORK/src/config.h"; \
	printf '{"cases":1}\n' > "$$WORK/tests/suite.json"; \
	: > "$$WORK/stages.log"; \
	$(MAKE) --no-print-directory -s -f "$(CODE_MK)" WORK_DIR="$$WORK" package; \
	test -f "$$WORK/build/app.bin"; \
	test -f "$$WORK/build/test-report.json"; \
	test -f "$$WORK/dist/service-1.0.0.tar.gz"; \
	ORDER="$$(tr '\n' ' ' < "$$WORK/stages.log" | sed 's/ $$//')"; \
	test "$$ORDER" = "compile test package"; \
	$(MAKE) --no-print-directory -s -f "$(CODE_MK)" WORK_DIR="$$WORK" package; \
	ORDER_AFTER="$$(tr '\n' ' ' < "$$WORK/stages.log" | sed 's/ $$//')"; \
	test "$$ORDER_AFTER" = "compile test package"; \
	printf 'pass\n'
