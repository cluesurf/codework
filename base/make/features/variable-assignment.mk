score := 10
score := $(shell expr $(score) + 15)
score := 40

.PHONY: all
all:
	@echo $(score)
