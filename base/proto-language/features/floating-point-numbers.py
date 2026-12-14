import math


def circle_area(radius: float) -> float:
    return 3.141592653589793 * radius * radius


area = circle_area(2.5)
positive_infinity = float("inf")
not_a_number = float("nan")

assert math.isclose(area, 19.634954084936208)
assert math.isinf(positive_infinity)
assert math.isnan(not_a_number) and not_a_number != not_a_number
print(area, positive_infinity, math.isnan(not_a_number))
