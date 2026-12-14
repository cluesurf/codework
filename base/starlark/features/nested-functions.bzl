def hypotenuse(width, height):
    def square(value):
        return value * value

    total = square(width) + square(height)
    if total == 0.0:
        return 0.0
    guess = total / 2.0
    for _ in range(16):
        guess = 0.5 * (guess + total / guess)
    return guess

print(hypotenuse(3.0, 4.0))   # 5.0
print(hypotenuse(5.0, 12.0))  # 13.0
