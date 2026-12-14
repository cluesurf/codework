// Compiled with Rhai on wasm32-unknown-unknown and exported via call_fn.
fn add(a, b) {
    a + b
}

let result = add(20, 22);
print(result); // 42
