# Execute directly without a separate compile step: make -s -f hello.mk
.PHONY: hello
hello:
	@echo "Hello, Ada!"
