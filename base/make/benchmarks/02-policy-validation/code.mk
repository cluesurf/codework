ENVIRONMENT ?= dev
PORT ?= 8080
REPLICAS ?= 1
RUN_AS_NON_ROOT ?= true
RUN_AS_USER ?= 10001
IMAGE_TAG ?= v1.4.2

.PHONY: validate
validate:
	@set -eu; \
	case "$(PORT)" in ''|*[!0-9]*) printf 'port_out_of_range\n' >&2; exit 1 ;; esac; \
	if [ "$(PORT)" -lt 1 ] || [ "$(PORT)" -gt 65535 ]; then printf 'port_out_of_range\n' >&2; exit 1; fi; \
	case "$(REPLICAS)" in ''|*[!0-9]*) printf 'prod_replicas_below_minimum\n' >&2; exit 1 ;; esac; \
	if [ "$(REPLICAS)" -lt 1 ]; then printf 'prod_replicas_below_minimum\n' >&2; exit 1; fi; \
	if [ "$(ENVIRONMENT)" = "prod" ] && [ "$(REPLICAS)" -lt 2 ]; then printf 'prod_replicas_below_minimum\n' >&2; exit 1; fi; \
	case "$(RUN_AS_USER)" in ''|*[!0-9]*) printf 'root_user_disallowed\n' >&2; exit 1 ;; esac; \
	if [ "$(RUN_AS_NON_ROOT)" != "true" ] || [ "$(RUN_AS_USER)" -le 0 ]; then printf 'root_user_disallowed\n' >&2; exit 1; fi; \
	if [ -z "$(strip $(IMAGE_TAG))" ]; then printf 'empty_image_tag\n' >&2; exit 1; fi; \
	printf 'valid\n'
