import math


def circle_area(radius: float) -> float:
    return 3.141592653589793 * radius * radius


area = circle_area(2.5)
pos_inf = float("inf")
not_a_number = float("nan")

assert math.isclose(area, 19.634954084936208)
assert math.isinf(pos_inf)
assert not_a_number != not_a_number
