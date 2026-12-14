# Embed a verbatim awk expression inside a Make macro
addFast = $(shell awk 'BEGIN { print $(1) + $(2) }')

RESULT := $(call addFast,17,25)

.PHONY: all
all:
	@echo $(RESULT)
