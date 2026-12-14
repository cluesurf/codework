# Compiled to a WebAssembly module with `lumen build --target wasm`
@export
cell add(a: Int, b: Int) -> Int
  return a + b
end

cell main() -> Int
  return add(20, 22)
end
