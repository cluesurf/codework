# Mojo's official LSP (`mojo-lsp-server`) reports hover signature
# `fn greet(name: String) -> String` and resolves go-to-definition to `greet`.
fn greet(name: String) -> String:
    return "Hello, " + name + "!"


fn main():
    print(greet("Ada"))
