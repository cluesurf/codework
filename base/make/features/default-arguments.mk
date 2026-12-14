# Fallback parameter using $(or ...) and default assignment ?=
DEFAULT_PUNCT ?= !
greet = Hello, $(1)$(or $(2),$(DEFAULT_PUNCT))

.PHONY: all
all:
	@echo "$(call greet,Ada)"
	@echo "$(call greet,Ada,?)"
