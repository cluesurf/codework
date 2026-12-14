func circleArea(radius: Float64): Float64 {
    return 3.141592653589793 * radius * radius
}

main() {
    let area = circleArea(2.5)
    let positiveInf = 1.0 / 0.0
    let notANumber = 0.0 / 0.0
    println("area=${area}")
    println("inf=${positiveInf}, isInf=${positiveInf.isInf()}")
    println("isNaN=${notANumber.isNaN()}, selfInequal=${notANumber != notANumber}")
}
