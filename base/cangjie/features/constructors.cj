class Rectangle {
    public let width: Int64
    public let height: Int64
    public let area: Int64

    public init(width: Int64, height: Int64) {
        if (width <= 0 || height <= 0) {
            throw IllegalArgumentException("Dimensions must be positive")
        }
        this.width = width
        this.height = height
        this.area = width * height
    }
}

main() {
    let rect = Rectangle(3, 6)
    println("width=${rect.width}, height=${rect.height}, area=${rect.area}")
    try {
        let _ = Rectangle(-1, 4)
    } catch (e: IllegalArgumentException) {
        println(e.message)
    }
}
