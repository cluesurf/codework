# Append in place with += while evaluating target index once via :=
SLOT_1 := 10
SLOT_2 := 20
callCounter :=
getIndex = $(eval callCounter += x)2

idx := $(getIndex)
SLOT_$(idx) := $(shell expr $(SLOT_$(idx)) + 5)

.PHONY: all
all:
	@echo "slot=$(SLOT_2) calls=$(words $(callCounter))"
