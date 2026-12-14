// Compile directly to WebAssembly with:
//   moc -c webassembly-target.mo -o add.wasm
// Exported canister method `add(20, 22)` evaluates to `42`.
actor Calculator {
  public func add(a : Int, b : Int) : async Int {
    a + b
  };
};
