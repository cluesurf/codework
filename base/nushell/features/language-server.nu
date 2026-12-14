# Start Nushell's built-in language server via `nu --lsp`.
# Hovering over `greet` reports `(name: string): nothing -> string`
# and go-to-definition resolves directly to the declaration below.

# Format a greeting for the given recipient.
def greet [name: string]: nothing -> string {
  $"Hello, ($name)!"
}

print (greet "Ada")
