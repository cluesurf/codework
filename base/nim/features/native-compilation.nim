# Compile directly to a native executable: nim c -d:release hello.nim
proc greet(name: string): string =
  "Hello, " & name & "!"

echo greet("Ada")
