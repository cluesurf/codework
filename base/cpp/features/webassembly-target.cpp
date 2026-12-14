// Compile to WebAssembly with Emscripten or WASI SDK:
// em++ -O2 -sSTANDALONE_WASM --no-entry -sEXPORTED_FUNCTIONS=_add add.cpp -o add.wasm
extern "C" __attribute__((used)) int add(int left, int right) {
    return left + right;
}
