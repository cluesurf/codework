# Format in place with the official formatter: nimpretty main.nim
proc greet(name: string): string =
  "Hello, " & name & "!"

echo greet("Ada")
