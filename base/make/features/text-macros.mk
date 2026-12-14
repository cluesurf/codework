define MAX_VALUE
$(shell awk 'BEGIN { a = ($(1)); b = ($(2)); print (a > b ? a : b) }')
endef

first := $(call MAX_VALUE,10,25)
second := $(call MAX_VALUE,3 + 4,6)

.PHONY: all
all:
	@echo $(first) $(second)
