WORK_DIR ?= .
STAGE_LOG := $(WORK_DIR)/stages.log

APP_BIN := $(WORK_DIR)/build/app.bin
TEST_REPORT := $(WORK_DIR)/build/test-report.json
PACKAGE_ARCHIVE := $(WORK_DIR)/dist/service-1.0.0.tar.gz

.PHONY: all compile test_stage package
all: package
compile: $(APP_BIN)
test_stage: $(TEST_REPORT)
package: $(PACKAGE_ARCHIVE)

$(APP_BIN): $(WORK_DIR)/src/main.c $(WORK_DIR)/src/config.h
	@mkdir -p $(dir $@)
	@cat $^ > $@
	@printf 'compile\n' >> $(STAGE_LOG)

$(TEST_REPORT): $(APP_BIN) $(WORK_DIR)/tests/suite.json
	@mkdir -p $(dir $@)
	@printf '{"status":"ok","binary":"%s"}\n' "$<" > $@
	@printf 'test\n' >> $(STAGE_LOG)

$(PACKAGE_ARCHIVE): $(APP_BIN) $(TEST_REPORT)
	@mkdir -p $(dir $@)
	@tar -czf $@ -C $(WORK_DIR) build/app.bin build/test-report.json
	@printf 'package\n' >> $(STAGE_LOG)
