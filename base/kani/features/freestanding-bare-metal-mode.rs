// Verify with Kani and compile freestanding with zero libc imports:
// rustc --crate-type staticlib -O freestanding-bare-metal-mode.rs
#![no_std]

#[unsafe(no_mangle)]
pub extern "C" fn add_mmio(first: u32, second: u32) -> u32 {
    first.wrapping_add(second)
}

#[kani::proof]
fn verify_add_mmio() {
    assert_eq!(add_mmio(19, 23), 42);
    let first: u32 = kani::any();
    let second: u32 = kani::any();
    assert_eq!(add_mmio(first, second), add_mmio(second, first));
}
