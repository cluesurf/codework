-- Run `futhark lsp` in any LSP-capable editor:
-- hovering on `greet` reports its inferred type and go-to-definition
-- jumps directly to the binding below.
def greet [n] (name: [n]u8) : []u8 =
  "Hello, " ++ name ++ "!"

entry main : []u8 =
  greet "Ada"
