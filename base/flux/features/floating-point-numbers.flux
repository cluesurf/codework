import "array"
import "math"

circleArea = (radius) => 3.141592653589793 * radius * radius
area = circleArea(radius: 2.5)
infVal = 1.0 / 0.0
nanVal = 0.0 / 0.0

array.from(rows: [
    {
        area: area,
        isInf: math.isInf(f: infVal, sign: 1),
        isNaN: math.isNaN(f: nanVal),
        nanNotEqualSelf: nanVal != nanVal,
    },
]) |> yield(name: "ieee754")
