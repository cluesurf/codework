# Compile to WebAssembly via Emscripten or WASI Clang:
# nim c --cpu:wasm32 --os:any --mm:none --noMain -d:release add.nim
proc add*(a, b: int32): int32 {.exportc, cdecl.} =
  a + b
