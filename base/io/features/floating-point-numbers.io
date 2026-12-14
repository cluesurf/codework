circleArea := method(radius,
    3.141592653589793 * radius * radius
)

overflow := 1.0 / 0.0
indeterminate := 0.0 / 0.0

circleArea(2.5) println                  // 19.634954084936208
overflow println                         // inf
indeterminate isNan println              // true
(indeterminate != indeterminate) println // true
