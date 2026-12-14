# Recursive '=' re-evaluates valueExpression on every reference
TICKS :=
nextTick = $(eval TICKS += x)$(words $(TICKS))
valueExpression = $(nextTick)
repeatTwice = $(shell expr $(valueExpression) + $(valueExpression))

TOTAL := $(repeatTwice)

.PHONY: all
all:
	@echo $(TOTAL)
