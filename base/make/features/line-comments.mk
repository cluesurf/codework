# Double an integer value passed to doubleValue
define doubleValue
$(shell expr $(1) \* 2)
endef

.PHONY: all
all:
	@echo $(call doubleValue,21) # prints 2 * 21
