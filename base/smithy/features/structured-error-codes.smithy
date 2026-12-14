$version: "2.0"

namespace example.diagnostics

// Smithy validator reports stable event ID "DefaultTraitValue"
// when a String value "abc" is assigned to an Integer default.
structure Counter {
    @required
    count: Integer = 0
}

metadata suppressions = [
    {
        id: "UnreferencedShape"
        namespace: "example.diagnostics"
        reason: "Standalone diagnostic schema example"
    }
]
