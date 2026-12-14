// Verify contracts with `prusti-rustc`, then emit WebAssembly:
// rustc --target wasm32-unknown-unknown --crate-type cdylib -O webassembly-target.rs -o add.wasm
use prusti_contracts::*;

#[requires(-1_000_000 <= a && a <= 1_000_000 && -1_000_000 <= b && b <= 1_000_000)]
#[ensures(result == a + b)]
#[unsafe(no_mangle)]
pub extern "C" fn add(a: i32, b: i32) -> i32 {
    a + b
}
