import kotlin.math.PI

sealed interface Shape {
    data class Circle(val radius: Double) : Shape
    data class Rectangle(val width: Double, val height: Double) : Shape
}

fun area(shape: Shape): Double = when (shape) {
    is Shape.Circle -> PI * shape.radius * shape.radius
    is Shape.Rectangle -> shape.width * shape.height
}

fun main() {
    println(area(Shape.Circle(2.0)))
    println(area(Shape.Rectangle(3.0, 4.0)))
}
