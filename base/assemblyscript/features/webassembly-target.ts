// Compile directly to WebAssembly:
// asc webassembly-target.ts --optimize --outFile add.wasm
export function add(first: i32, second: i32): i32 {
  return first + second;
}

assert(add(20, 22) == 42);
