# Compile one shared source tree to native C and JavaScript:
# nim c -r greet.nim
# nim js -r greet.nim
proc greet*(name: string): string =
  "Hello, " & name & "!"

echo greet("Ada")
