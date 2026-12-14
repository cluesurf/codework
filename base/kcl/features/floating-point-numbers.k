import math

circleArea = lambda radius: float -> float {
    3.141592653589793 * radius * radius
}

area: float = circleArea(2.5)
positiveInf: float = float("inf")
notANumber: float = float("nan")

assert abs(area - 19.634954084936208) < 1e-12
assert math.isinf(positiveInf) == True
assert math.isnan(notANumber) == True
assert (notANumber != notANumber) == True
