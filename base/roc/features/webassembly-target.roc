# Compile directly to a WebAssembly module with:
# roc build --target wasm32 main.roc
module [add]

add : I32, I32 -> I32
add = |a, b|
    a + b

expect add(20i32, 22i32) == 42i32
