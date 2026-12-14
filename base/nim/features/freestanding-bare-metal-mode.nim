# Compile OS-free without libc or heap runtime:
# nim c --os:standalone --mm:none --compileOnly --noMain mmio.nim
proc addMmio*(a, b: uint32): uint32 {.exportc: "add_mmio", cdecl, noSideEffect.} =
  a + b
