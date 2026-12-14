$version: "2.0"

// Single Smithy model generates TypeScript, Rust, and JVM SDKs
namespace example.shared

@http(method: "GET", uri: "/greet/{name}")
operation Greet {
    input := {
        @required
        @httpLabel
        name: String
    }
    output := {
        @required
        message: String
    }
}

service GreeterService {
    version: "2026-01-01"
    operations: [Greet]
}
