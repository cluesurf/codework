CODE_MK ?= code.mk

.PHONY: test
test:
	@dev="$$( $(MAKE) --no-print-directory -s -f "$(CODE_MK)" manifest ENVIRONMENT=dev )"; \
	test "$$dev" = "name=web-api environment=dev port=8080 replicas=1 memory_limit_mb=512 healthcheck_path=/healthz healthcheck_interval=15 healthcheck_timeout=2 healthcheck_retries=3"
	@prod="$$( $(MAKE) --no-print-directory -s -f "$(CODE_MK)" manifest ENVIRONMENT=prod )"; \
	test "$$prod" = "name=web-api environment=prod port=8080 replicas=3 memory_limit_mb=2048 healthcheck_path=/healthz healthcheck_interval=5 healthcheck_timeout=2 healthcheck_retries=5"
	@custom="$$( $(MAKE) --no-print-directory -s -f "$(CODE_MK)" manifest ENVIRONMENT=prod REPLICAS=5 PORT=9090 MEMORY_LIMIT_MB=4096 HEALTHCHECK_PATH=/readyz )"; \
	test "$$custom" = "name=web-api environment=prod port=9090 replicas=5 memory_limit_mb=4096 healthcheck_path=/readyz healthcheck_interval=5 healthcheck_timeout=2 healthcheck_retries=5"
	@printf 'pass\n'
