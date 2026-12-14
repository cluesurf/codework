N ?= -4
LOG :=

ifeq ($(N),0)
  LOG += zero
else ifneq ($(findstring -,$(N)),)
  LOG += neg
else
  LOG += pos
endif

.PHONY: all
all:
	@echo $(LOG)
