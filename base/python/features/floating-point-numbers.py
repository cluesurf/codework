import math


def circle_area(radius: float) -> float:
    return 3.141592653589793 * radius * radius


infinity = float("inf")
not_a_number = float("nan")
print(circle_area(2.5))
print(infinity, math.isnan(not_a_number), not_a_number != not_a_number)
