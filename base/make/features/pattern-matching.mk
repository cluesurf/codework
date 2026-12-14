# Classify scores using GNU Make pattern filtering
classifyScore = $(if $(filter 100,$(1)),perfect,$(if $(filter 8% 9%,$(1)),strong,$(if $(filter 6% 7%,$(1)),passing,retry)))

.PHONY: all
all:
	@echo "100 -> $(call classifyScore,100)"
	@echo "88  -> $(call classifyScore,88)"
	@echo "65  -> $(call classifyScore,65)"
	@echo "42  -> $(call classifyScore,42)"
