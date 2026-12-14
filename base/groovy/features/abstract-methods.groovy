abstract class Shape {
    abstract double area()

    String summary() {
        return "area=${area()}"
    }
}

class Rectangle extends Shape {
    final double width
    final double height

    Rectangle(double width, double height) {
        this.width = width
        this.height = height
    }

    @Override
    double area() {
        return width * height
    }
}

// new Shape() // compile error: cannot instantiate abstract class
def rectangle = new Rectangle(4.0d, 5.0d)
assert rectangle.summary() == 'area=20.0'
println rectangle.summary()
