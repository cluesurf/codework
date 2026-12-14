class Rectangle {
    public val int width
    public val int height
    public val int area

    new(int width, int height) {
        if (width <= 0 || height <= 0) {
            throw new IllegalArgumentException("Width and height must be positive")
        }
        this.width = width
        this.height = height
        this.area = width * height
    }
}

class ConstructorsDemo {
    def static void main(String[] args) {
        val rectangle = new Rectangle(3, 6)
        println(rectangle.width + "x" + rectangle.height + "=" + rectangle.area) // 3x6=18
        try {
            new Rectangle(-1, 4)
        } catch (IllegalArgumentException error) {
            println(error.message)
        }
    }
}
