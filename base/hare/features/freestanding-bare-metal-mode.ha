// Compile without any OS runtime, libc, or heap allocator linkage:
//   hare build -t o -T +freestanding -o mmio.o freestanding-bare-metal-mode.ha
export @symbol("add_mmio") fn add_mmio(a: u32, b: u32) u32 = {
	return a + b;
};
