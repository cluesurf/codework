# Interpolate parameters directly into a Make template expression
formatStatus = Hello, $(1) ($(2) unread)

status := $(call formatStatus,Ada,3)

.PHONY: all
all:
	@echo "$(status)"
