// Compile directly to a standalone WebAssembly module:
//   faust -lang wasm webassembly-target.dsp -o add.wasm
declare name "add";
declare version "1.0.0";

add(a, b) = a + b;

// Exports a zero-allocation DSP compute kernel yielding add(20, 22) -> 42
process = add(20, 22);
