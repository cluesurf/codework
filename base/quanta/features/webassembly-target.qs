// Compiled to portable .wasm target exporting add(i64, i64) -> i64
contract WasmMath {
  entry add(a: i64, b: i64) -> i64 {
    return a + b;
  }

  entry verify_export() {
    guard add(20, 22) == 42;
  }
}
