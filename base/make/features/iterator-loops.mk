empty :=
space := $(empty) $(empty)
words := ant bear cat
lengths := $(foreach w,$(words),$(shell printf '%s' "$(w)" | wc -c | tr -d ' '))
total := $(shell expr $(subst $(space), + ,$(strip $(lengths))))

.PHONY: all
all:
	@echo $(total)
