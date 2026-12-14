func circleArea(_ radius: Double) -> Double {
    3.141592653589793 * radius * radius
}

let positiveInfinity = 1.0 / 0.0
let notANumber = 0.0 / 0.0

print(circleArea(2.5))
print(positiveInfinity)
print(notANumber.isNaN, notANumber != notANumber)
