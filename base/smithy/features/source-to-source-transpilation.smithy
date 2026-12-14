$version: "2.0"

// Transpiles via smithy-typescript or smithy-rs codegen into typed source
namespace example.greet

@examples([
    {
        title: "Greet Ada"
        input: { name: "Ada" }
        output: { greeting: "Hello, Ada!" }
    }
])
operation Greet {
    input := { @required name: String }
    output := { @required greeting: String }
}
