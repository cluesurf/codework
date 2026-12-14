$version: "2.0"

namespace example.math

service BoundsService {
    version: "2026-01-01"
    operations: [Clamp]
}

operation Clamp {
    input := {
        @required
        value: Integer
        @required
        low: Integer
        @required
        high: Integer
    }
    output := {
        @required
        result: Integer
    }
}
