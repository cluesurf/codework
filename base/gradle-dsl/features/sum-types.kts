sealed interface Shape
data class Circle(val radius: Double) : Shape
data class Rectangle(val width: Double, val height: Double) : Shape

fun area(shape: Shape): Double = when (shape) {
    is Circle -> kotlin.math.PI * shape.radius * shape.radius
    is Rectangle -> shape.width * shape.height
}

println(area(Circle(2.0)))
println(area(Rectangle(3.0, 4.0)))
