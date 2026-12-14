# Shared module compiled to LIR VM bytecode and WebAssembly targets:
#   lumen build greet.lm.md --target vm
#   lumen build greet.lm.md --target wasm
cell greet(name: String) -> String
  return "Hello, " + name + "!"
end

cell main() -> Unit
  print(greet("Ada"))
end
