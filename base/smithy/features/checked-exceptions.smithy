$version: "2.0"

namespace example.net

operation ReadPort {
    input := {
        @required
        text: String
    }
    output := {
        @required
        port: Integer
    }
    errors: [InvalidPortError]
}

@error("client")
structure InvalidPortError {
    @required
    message: String
}
