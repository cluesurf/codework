double circleArea(double radius) {
    return 3.141592653589793d * radius * radius
}

double area = circleArea(2.5d)
double infinity = 1.0d / 0.0d
double notANumber = 0.0d / 0.0d

assert Math.abs(area - 19.634954084936208d) < 1e-12d
assert Double.isInfinite(infinity)
assert Double.isNaN(notANumber) && (notANumber != notANumber)
println([area, infinity, notANumber])
