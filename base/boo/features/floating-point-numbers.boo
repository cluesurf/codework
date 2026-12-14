def circleArea(radius as double) as double:
    return 3.141592653589793 * radius * radius

area = circleArea(2.5)
zero = 0.0
positiveInfinity = 1.0 / zero
notANumber = 0.0 / zero

print("area=$(area)")                                       # 19.6349540849362
print("isInfinity=$(double.IsInfinity(positiveInfinity))")  # True
print("isNaN=$(double.IsNaN(notANumber))")                  # True
print("nanNotEqualSelf=$(notANumber != notANumber)")        # True
