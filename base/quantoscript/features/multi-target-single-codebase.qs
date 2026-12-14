# Run the identical module across QuantoScript's VM, C99, and WebAssembly engines:
# qs vm greet.qs
# qs c greet.qs -o greet.c
# qs wasm greet.qs -o greet.wasm

func greet(name) {
    return "Hello, " + name + "!"
}

print(greet("Ada"))
