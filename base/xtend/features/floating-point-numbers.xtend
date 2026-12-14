class FloatingPointNumbers {
    def static double circleArea(double radius) {
        3.141592653589793 * radius * radius
    }

    def static void main(String[] args) {
        val double area = circleArea(2.5)
        val double positiveInfinity = 1.0 / 0.0
        val double notANumber = 0.0 / 0.0
        println(area)                       // 19.634954084936208
        println(positiveInfinity)           // Infinity
        println(Double.isNaN(notANumber))   // true
        println(notANumber != notANumber)   // true
    }
}
