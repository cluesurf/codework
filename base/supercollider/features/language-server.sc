// SuperCollider LanguageServer.quark exposes hover and go-to-definition.
Greeter {
    *greet { |name|
        ^("Hello, " ++ name ++ "!")
    }
}

// Client editors query Greeter.greet for signature and source span.
