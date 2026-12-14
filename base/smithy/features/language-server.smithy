$version: "2.0"

// smithy-language-server supplies hover types and go-to-definition
namespace example.hello

/// Non-empty caller name target for LSP go-to-definition.
@length(min: 1)
string PersonName

/// Greets a caller by name.
operation Greet {
    input := { @required name: PersonName }
    output := { @required message: String }
}
