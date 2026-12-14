# Keyword-delimited conditional block (ifeq ... else ... endif)
N ?= 7

ifeq ($(N),0)
  SIGN := zero
else ifneq ($(findstring -,$(N)),)
  SIGN := negative
else
  SIGN := positive
endif

.PHONY: all
all:
	@echo $(SIGN)
