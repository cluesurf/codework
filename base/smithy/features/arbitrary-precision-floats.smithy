$version: "2.0"

namespace example.math

structure HighPrecisionValues {
    @required
    oneSeventh: BigDecimal
    @required
    sqrtTwo: BigDecimal
}

operation ComputeHighPrecision {
    input := {
        @range(min: 1, max: 100)
        digits: Integer = 50
    }
    output: HighPrecisionValues
}
