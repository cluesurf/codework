// Compile to freestanding C/Rust with zero OS, libc, or heap allocator imports:
//   faust -lang c -nvi freestanding-bare-metal-mode.dsp -o add_mmio.c
declare name "add_mmio";
declare options "[nvoices:0]";

add_mmio(a, b) = int(a) + int(b);

// Emits a bare-metal compute function using only registers: add_mmio(19, 23) -> 42
process = add_mmio(19, 23);
