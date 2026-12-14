// Compile one shared .dsp source across multiple distinct target ecosystems:
//   faust -lang rust multi-target-single-codebase.dsp -o dsp.rs
//   faust -lang wasm multi-target-single-codebase.dsp -o dsp.wasm
//   faust -lang cpp  multi-target-single-codebase.dsp -o dsp.cpp
declare name "greet";
declare description "Hello, Ada!";

scaleGain(level) = *(level);

// Identical sample output across Rust, WebAssembly, C++, and Java backends
process = 1.0 : scaleGain(0.5);
