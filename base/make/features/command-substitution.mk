# Capture standard output of an inline command with $(shell ...)
greeting := $(shell echo hello)
message := Captured: $(greeting)

.PHONY: all
all:
	@echo "$(message)"
