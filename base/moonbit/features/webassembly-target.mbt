// moon.pkg.json: { "link": { "wasm-gc": { "exports": ["add"] } } }
// Compile to WebAssembly: `moon build --target wasm-gc --release`
pub fn add(a : Int, b : Int) -> Int {
  a + b
}
