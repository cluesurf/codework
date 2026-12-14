// Verify and compile freestanding with zero std/libc imports:
// verus --crate-type=staticlib --no-std freestanding-bare-metal-mode.rs
#![no_std]

use vstd::prelude::*;

verus! {

pub fn add_mmio_verified(a: u32, b: u32) -> (sum: u32)
    requires
        a + b <= u32::MAX,
    ensures
        sum == a + b,
{
    a + b
}

} // verus!

#[unsafe(no_mangle)]
pub extern "C" fn add_mmio(a: u32, b: u32) -> u32 {
    a.wrapping_add(b)
}
