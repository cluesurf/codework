// Compile to WebAssembly:
// odin build . -target:freestanding_wasm32 -out:math.wasm
package mathwasm

@(export)
add :: proc "c" (a, b: i32) -> i32 {
	return a + b
}
