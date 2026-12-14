// Compile to a .wasm component with jco / ComponentizeJS or load a compiled module:
export function add(a, b) {
  return (a | 0) + (b | 0)
}

console.log(add(20, 22))
