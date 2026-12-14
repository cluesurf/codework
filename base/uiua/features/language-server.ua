# Official LSP server (`uiua lsp`) reports inferred signature |1.1, glyph docs,
# and go-to-definition for Greet inside any LSP-capable editor.
# Return a greeting for the given name.
# greeting ? name
Greet ← |1.1 $"Hello, _!"

Message ← Greet "Ada"
⍤ "expected Hello, Ada!" ≍ "Hello, Ada!" Message
&p Message
