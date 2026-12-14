# Compile to WebAssembly with ruby.wasm:
#   rbwasm build --ruby-version 3.3 -o ruby-add.wasm
# Invoke exported Ruby logic from a WASI or JS host via ruby.wasm.
def add(first, second)
  first + second
end

puts add(20, 22)
