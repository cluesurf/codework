ifeq ($(OS),Windows_NT)
  platform_sep := \\
else
  platform_sep := /
endif

.PHONY: all
all:
	@printf '%s\n' '$(platform_sep)'
