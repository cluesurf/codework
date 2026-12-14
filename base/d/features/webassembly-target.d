// Compile to WebAssembly with LDC:
// ldc2 --mtriple=wasm32-unknown-unknown-wasm -betterC -O2 -L--no-entry -L--export=add webassembly-target.d -of=add.wasm
extern (C) int add(int a, int b) pure nothrow @nogc @safe {
    return a + b;
}
