spec "wasm-adder" {
  version "0.1.0"
}

// SpecForge domain plugins compile to portable WebAssembly (.wasm) modules
use "@specforge/wasm"

behavior add "Export add(a, b) from WebAssembly extension module" {
  status   verified
  contract "add(20, 22) returns 42 inside the .wasm runtime"

  verify unit "exported add(20, 22) evaluates to 42"
}
