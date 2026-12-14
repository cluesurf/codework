# Build shared library: nim c --app:lib --noMain --mm:arc multiply.nim
proc multiplyValues*(a, b: cint): cint {.exportc, dynlib, cdecl.} =
  a * b
