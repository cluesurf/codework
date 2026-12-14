module wasm_add

// Compile with: swarmx build wasm_add.sw -o wasm_add.wasm
pub export def add(a: int, b: int) -> int {
    return a + b
}

test "exported WebAssembly function sums inputs" {
    assert add(20, 22) == 42
}
