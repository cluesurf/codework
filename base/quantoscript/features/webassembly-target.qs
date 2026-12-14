# Compile module to a standalone .wasm artifact:
# qs wasm add.qs -o add.wasm

func add(a, b) {
    return a + b
}

print(add(20, 22))
