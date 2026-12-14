// Flix ships with a built-in LSP server (`flix lsp`) providing hover signature
// `def greet(name: String): String` and go-to-definition inside any LSP editor.
pub def greet(name: String): String =
    "Hello, ${name}!"

def main(): Unit \ IO =
    println(greet("Ada"))
