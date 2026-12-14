# Compile to WebAssembly (WASI) with:
# crystal build --target wasm32-wasi --release add.cr -o add.wasm
fun add(a : Int32, b : Int32) : Int32
  a + b
end

puts add(20, 22)
