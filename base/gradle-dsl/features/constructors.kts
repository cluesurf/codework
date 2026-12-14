class Rectangle(val width: Int, val height: Int) {
    val area: Int

    init {
        require(width > 0 && height > 0) { "Dimensions must be positive" }
        area = width * height
    }
}

val box = Rectangle(3, 6)
println("width=${box.width}, height=${box.height}, area=${box.area}")

try {
    Rectangle(-1, 4)
} catch (error: IllegalArgumentException) {
    println("rejected: ${error.message}")
}
