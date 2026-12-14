$version: "2.0"

namespace example.math

/// Multiplies an integer by two.
operation Double {
    input := {
        /// The integer value to double.
        @required
        n: Integer
    }
    output := {
        /// The doubled result (12 when n is 6).
        @required
        value: Integer
    }
}
