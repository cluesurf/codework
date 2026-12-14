# Join three physical lines into one logical expression using trailing \
total := $(shell expr \
  10 + \
  20 + 30)

.PHONY: all
all:
	@echo $(total)
