# Build a single static binary with musl:
# nim c -d:release --gcc.exe:musl-gcc --gcc.linkerexe:musl-gcc --passL:-static hello.nim
proc greet(name: string): string =
  "Hello, " & name & "!"

echo greet("Ada")
