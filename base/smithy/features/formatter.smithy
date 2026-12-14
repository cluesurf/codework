$version: "2.0"

// Format deterministically with: smithy format model/greet.smithy
namespace example.hello

operation Greet {
    input := {
        @required
        name: String
    }
    output := {
        @required
        message: String
    }
}
