import math


def hypotenuse(width: float, height: float) -> float:
    def square(value: float) -> float:
        return value * value

    return math.sqrt(square(width) + square(height))


print(hypotenuse(3.0, 4.0))
print(hypotenuse(5.0, 12.0))
