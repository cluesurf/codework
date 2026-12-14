CODE_MK ?= code.mk

.PHONY: test
test:
	@$(MAKE) --no-print-directory -s -f "$(CODE_MK)" validate ENVIRONMENT=dev PORT=8080 REPLICAS=1 RUN_AS_NON_ROOT=true RUN_AS_USER=10001 IMAGE_TAG=v1.4.2 >/dev/null
	@$(MAKE) --no-print-directory -s -f "$(CODE_MK)" validate ENVIRONMENT=prod PORT=8443 REPLICAS=3 RUN_AS_NON_ROOT=true RUN_AS_USER=10001 IMAGE_TAG=v1.4.2 >/dev/null
	@! $(MAKE) --no-print-directory -s -f "$(CODE_MK)" validate ENVIRONMENT=prod PORT=0 REPLICAS=3 RUN_AS_NON_ROOT=true RUN_AS_USER=10001 IMAGE_TAG=v1.4.2 >/dev/null 2>&1
	@! $(MAKE) --no-print-directory -s -f "$(CODE_MK)" validate ENVIRONMENT=prod PORT=70000 REPLICAS=3 RUN_AS_NON_ROOT=true RUN_AS_USER=10001 IMAGE_TAG=v1.4.2 >/dev/null 2>&1
	@! $(MAKE) --no-print-directory -s -f "$(CODE_MK)" validate ENVIRONMENT=prod PORT=8080 REPLICAS=1 RUN_AS_NON_ROOT=true RUN_AS_USER=10001 IMAGE_TAG=v1.4.2 >/dev/null 2>&1
	@! $(MAKE) --no-print-directory -s -f "$(CODE_MK)" validate ENVIRONMENT=prod PORT=8080 REPLICAS=3 RUN_AS_NON_ROOT=true RUN_AS_USER=0 IMAGE_TAG=v1.4.2 >/dev/null 2>&1
	@! $(MAKE) --no-print-directory -s -f "$(CODE_MK)" validate ENVIRONMENT=prod PORT=8080 REPLICAS=3 RUN_AS_NON_ROOT=false RUN_AS_USER=10001 IMAGE_TAG=v1.4.2 >/dev/null 2>&1
	@! $(MAKE) --no-print-directory -s -f "$(CODE_MK)" validate ENVIRONMENT=prod PORT=8080 REPLICAS=3 RUN_AS_NON_ROOT=true RUN_AS_USER=10001 IMAGE_TAG="" >/dev/null 2>&1
	@printf 'pass\n'
