# Construct Make syntax at runtime and evaluate it with $(eval ...)
expr_code := RESULT := $$(shell expr 6 \* 7)
$(eval $(expr_code))

.PHONY: all
all:
	@echo $(RESULT)
