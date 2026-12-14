// Compile without OS runtime: manitc compile --target llvm --freestanding mmio.mt
#![no_std]

pub extern "C" fn add_mmio(a: u32, b: u32) -> u32 {
    return a + b;
}
