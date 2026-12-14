class Rectangle {
    final int width
    final int height
    final int area

    Rectangle(int width, int height) {
        if (width <= 0 || height <= 0) {
            throw new IllegalArgumentException('dimensions must be positive')
        }
        this.width = width
        this.height = height
        this.area = width * height
    }
}

def rectangle = new Rectangle(3, 6)
assert rectangle.width == 3 && rectangle.height == 6 && rectangle.area == 18
try {
    new Rectangle(-1, 4)
    assert false
} catch (IllegalArgumentException error) {
    println error.message
}
