$version: "2.0"

namespace example.net

operation ParsePort {
    input := { @required text: String }
    output := { @required port: Integer }
    errors: [PortError]
}

enum PortErrorKind {
    EMPTY = "Empty"
    OUT_OF_RANGE = "OutOfRange"
}

@error("client")
structure PortError {
    @required
    kind: PortErrorKind
}
