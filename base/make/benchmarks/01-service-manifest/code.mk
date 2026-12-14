ENVIRONMENT ?= dev
SERVICE_NAME ?= web-api
PORT ?= 8080
HEALTHCHECK_PATH ?= /healthz
HEALTHCHECK_TIMEOUT ?= 2

ifeq ($(ENVIRONMENT),dev)
REPLICAS ?= 1
MEMORY_LIMIT_MB ?= 512
HEALTHCHECK_INTERVAL ?= 15
HEALTHCHECK_RETRIES ?= 3
else ifeq ($(ENVIRONMENT),prod)
REPLICAS ?= 3
MEMORY_LIMIT_MB ?= 2048
HEALTHCHECK_INTERVAL ?= 5
HEALTHCHECK_RETRIES ?= 5
else
$(error unknown environment: $(ENVIRONMENT))
endif

.PHONY: manifest
manifest:
	@printf 'name=%s environment=%s port=%s replicas=%s memory_limit_mb=%s healthcheck_path=%s healthcheck_interval=%s healthcheck_timeout=%s healthcheck_retries=%s\n' \
		"$(SERVICE_NAME)" "$(ENVIRONMENT)" "$(PORT)" "$(REPLICAS)" "$(MEMORY_LIMIT_MB)" \
		"$(HEALTHCHECK_PATH)" "$(HEALTHCHECK_INTERVAL)" "$(HEALTHCHECK_TIMEOUT)" "$(HEALTHCHECK_RETRIES)"
