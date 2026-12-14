$version: "2.0"

namespace example.math

@examples([
    {
        title: "Circle area and IEEE-754 special values"
        input: { radius: 2.5 }
        output: {
            area: 19.634954084936208
            overflow: "Infinity"
            indeterminate: "NaN"
        }
    }
])
operation CircleArea {
    input := { @required radius: Double }
    output := {
        @required area: Double
        overflow: Double
        indeterminate: Double
    }
}
