# Leading tab indentation strictly delimits Make recipe blocks
N ?= -5

.PHONY: classify-sign
classify-sign:
	@if [ $(N) -gt 0 ]; then \
		echo positive; \
	elif [ $(N) -lt 0 ]; then \
		echo negative; \
	else \
		echo zero; \
	fi
