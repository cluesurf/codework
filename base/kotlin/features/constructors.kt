class Rectangle(val width: Int, val height: Int) {
    val area: Int

    init {
        require(width > 0 && height > 0) { "Dimensions must be positive" }
        area = width * height
    }
}

fun main() {
    val rectangle = Rectangle(3, 6)
    println("${rectangle.width}x${rectangle.height} = ${rectangle.area}")
    try {
        Rectangle(-1, 4)
    } catch (error: IllegalArgumentException) {
        println(error.message)
    }
}
