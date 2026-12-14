# `kcl-language-server` provides LSP hover type `(name: str) -> str`
# and go-to-definition for symbols across KCL modules.
greet = lambda name: str -> str {
    "Hello, ${name}!"
}

greeting = greet("Ada")
assert greeting == "Hello, Ada!"
