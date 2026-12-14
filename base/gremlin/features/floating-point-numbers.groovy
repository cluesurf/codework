double circleArea(double radius) {
    3.141592653589793d * radius * radius
}

double area = circleArea(2.5d)
double inf = 1.0d / 0.0d
double nan = 0.0d / 0.0d

assert Math.abs(area - 19.634954084936208d) < 1e-12d
assert Double.isInfinite(inf)
assert Double.isNaN(nan) && (nan != nan)
