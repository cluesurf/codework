// Workaround: verify logic on the host with Kani, then compile the verified crate to Wasm:
// rustc --target wasm32-unknown-unknown --crate-type cdylib -O webassembly-target.rs -o add.wasm
#[unsafe(no_mangle)]
pub extern "C" fn add(first: i32, second: i32) -> i32 {
    first.wrapping_add(second)
}

#[kani::proof]
fn verify_wasm_add() {
    assert_eq!(add(20, 22), 42);
    let first: i32 = kani::any();
    let second: i32 = kani::any();
    assert_eq!(add(first, second), add(second, first));
}
