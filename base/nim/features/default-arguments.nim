proc greet(name: string, punctuation = "!"): string =
  "Hello, " & name & punctuation

echo greet("Ada")
echo greet("Ada", "?")
