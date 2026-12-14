// Compile to WebAssembly via V's Emscripten target or WASM backend:
// v -os wasm32_emscripten -o add.wasm webassembly-target.v
module wasm_add

@[export: 'add']
pub fn add(a i32, b i32) i32 {
	return a + b
}
