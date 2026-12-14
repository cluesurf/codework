// Compile freestanding with zero OS or libc imports:
// rustc --crate-type staticlib -O freestanding-bare-metal-mode.rs
#![no_std]

#[unsafe(no_mangle)]
pub extern "C" fn add_mmio(a: u32, b: u32) -> u32 {
    a + b
}
