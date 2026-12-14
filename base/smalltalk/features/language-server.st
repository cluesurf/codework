"Smalltalk Language Server (Pharo Language Server / gst-lsp) provides LSP hover and go-to-definition."
Object subclass: Greeter [
    Greeter class >> greet: name [
        "Return a formatted greeting for name (String -> String)."
        ^'Hello, ', name, '!'
    ]
]

Eval [
    Transcript show: (Greeter greet: 'Ada'); cr.
]
