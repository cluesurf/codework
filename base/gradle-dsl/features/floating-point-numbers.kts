fun circleArea(radius: Double): Double =
    3.141592653589793 * radius * radius

val positiveInfinity = 1.0 / 0.0
val notANumber = 0.0 / 0.0

println(circleArea(2.5))
println(positiveInfinity)
println("isNaN=${notANumber.isNaN()}, unequalSelf=${notANumber != notANumber}")
