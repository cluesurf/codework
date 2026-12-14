circleArea(r) = 3.141592653589793 * r * r
area = circleArea(2.5)
infVal = 1.0 / 0.0
nanVal = 0.0 / 0.0
print sprintf("area=%.15f inf=%g nan_eq=%d", area, infVal, nanVal == nanVal)
