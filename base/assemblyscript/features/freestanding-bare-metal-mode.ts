// Compile freestanding with zero GC, allocator, or host runtime imports:
// asc freestanding-bare-metal-mode.ts --runtime stub --noAssert --optimize --outFile mmio.wasm
export function addMmio(first: u32, second: u32): u32 {
  return first + second;
}

export function verifyMmio(): bool {
  return addMmio(19, 23) == 42;
}
