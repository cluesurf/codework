# The Verse language server in UEFN / VS Code exposes hover type
# `(Name : string) : string` and go-to-definition for Greet.
Greet<public>(Name : string) : string =
    "Hello, {Name}!"

RunGreeting() : string =
    Greet("Ada")
