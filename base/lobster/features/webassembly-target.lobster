// Compile to WebAssembly (.wasm) via `lobster --cpp` and Emscripten
def add(a: int, b: int) -> int:
    return a + b

assert add(20, 22) == 42
print(add(20, 22))
