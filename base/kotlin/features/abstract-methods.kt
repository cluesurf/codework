abstract class Shape {
    abstract fun area(): Double
    fun summary(): String = "area=${area()}"
}

class Rectangle(val width: Double, val height: Double) : Shape() {
    override fun area(): Double = width * height
}

fun main() {
    val shape: Shape = Rectangle(4.0, 5.0)
    println(shape.summary())
    // Shape() // compile error: cannot create an instance of an abstract class
}
