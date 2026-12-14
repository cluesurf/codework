-- Export C-ABI symbol compiled to WebAssembly via `lean -c add.c Add.lean`
-- followed by WASI/Emscripten C compilation (`emcc` or `clang --target=wasm32-wasi`).
@[export add]
def add (a b : Int32) : Int32 :=
  a + b

def checkAdd : Int32 :=
  add 20 22
