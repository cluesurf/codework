// Compile to WebAssembly (WasmGC):
// dart compile wasm add.dart -o add.wasm
@pragma('wasm:export', 'add')
int add(int a, int b) => a + b;

void main() {
  print(add(20, 22));
}
