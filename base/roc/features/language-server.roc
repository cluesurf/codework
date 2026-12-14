# Start the official language server with `roc_language_server` to get hover
# types (`Str -> Str`) and go-to-definition for `greet` in any LSP editor.
module [greet]

## Return a friendly greeting for `name`.
greet : Str -> Str
greet = |name|
    "Hello, $(name)!"

expect greet("Ada") == "Hello, Ada!"
