# Independent target rules execute concurrently under -j
MAKEFLAGS += -j4
xs := 1 2 3 4 5 6
ys := $(addprefix out/sq-,$(xs))

.PHONY: all
all: $(ys)
	@cat $(ys)

out/sq-%:
	@mkdir -p out
	@echo $$(($* * $*)) > $@
