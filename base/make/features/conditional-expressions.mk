temp := 22
tier := $(if $(shell test $(temp) -ge 30 && echo 1),hot,$(if $(shell test $(temp) -ge 15 && echo 1),mild,cold))

.PHONY: all
all:
	@echo $(tier)
