# nimlangserver (backed by nimsuggest) provides hover signature
# `proc greet*(name: string): string` and go-to-definition over LSP.
proc greet*(name: string): string =
  "Hello, " & name & "!"

echo greet("Ada")
