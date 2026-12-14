import math


def hypotenuse(width, height):
    def square(value):
        return value * value

    return math.sqrt(square(width) + square(height))


print(hypotenuse(3.0, 4.0))
print(hypotenuse(5.0, 12.0))
