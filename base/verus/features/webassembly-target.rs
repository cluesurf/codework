// Workaround workflow: verify specs with `verus`, then compile the erased Rust module to Wasm:
// rustc --target wasm32-unknown-unknown --crate-type cdylib -O webassembly-target.rs -o add.wasm
use vstd::prelude::*;

verus! {

pub fn add_verified(a: i32, b: i32) -> (sum: i32)
    requires
        i32::MIN <= a + b <= i32::MAX,
    ensures
        sum == a + b,
{
    a + b
}

} // verus!

#[unsafe(no_mangle)]
pub extern "C" fn add(a: i32, b: i32) -> i32 {
    a.wrapping_add(b)
}
