$version: "2.0"

namespace example.math

// Doubles the integer input value n
operation DoubleValue {
    input := {
        @required
        n: Integer
    }
    output := {
        @required
        result: Integer // returns 2 * n
    }
}
