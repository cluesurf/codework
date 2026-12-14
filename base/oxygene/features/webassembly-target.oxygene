namespace WasmMath;

// Compiled via Elements Island to a standalone .wasm module.
[SymbolName('add'), DllExport]
method Add(a, b: Int32): Int32;
begin
  exit a + b;
end;

end.
