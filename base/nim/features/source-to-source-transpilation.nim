# Transpile to readable JavaScript or C source:
# nim js greet.nim && node greet.js
# nim c --compileOnly greet.nim
proc greet*(name: string): string =
  "Hello, " & name & "!"

echo greet("Ada")
