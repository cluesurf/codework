# Sigils ($) expand scalar, list, and map-style variables in Make
count := 2
scores := 10 20
meta_active := 1
total := $(shell expr $(count) + $(words $(scores)))

.PHONY: all
all:
	@echo "total=$(total) active=$(meta_active) target=$@"
