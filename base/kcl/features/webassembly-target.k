# KCL modules compile and execute directly on the WebAssembly runtime (`kcl-wasm`).
add = lambda a: int, b: int -> int {
    a + b
}

result = add(20, 22)
assert result == 42
