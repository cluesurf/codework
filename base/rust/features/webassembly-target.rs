// Compile to WebAssembly:
// rustc --target wasm32-unknown-unknown --crate-type cdylib -O webassembly-target.rs -o add.wasm
#[unsafe(no_mangle)]
pub extern "C" fn add(a: i32, b: i32) -> i32 {
    a + b
}
