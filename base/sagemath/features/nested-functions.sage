def hypotenuse(width, height):
    def square(value):
        return value * value

    return sqrt(square(width) + square(height))


assert hypotenuse(3.0, 4.0) == 5.0
assert hypotenuse(5.0, 12.0) == 13.0
print(hypotenuse(3.0, 4.0), hypotenuse(5.0, 12.0))
