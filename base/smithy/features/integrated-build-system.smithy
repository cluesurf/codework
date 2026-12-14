$version: "2.0"

// Build via official toolchain: smithy build
namespace example.cli

service GreetCli {
    version: "2026-01-01"
    operations: [Greet]
}

operation Greet {
    input := { @required name: String }
    output := { @required message: String }
}
