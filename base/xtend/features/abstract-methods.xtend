abstract class Shape {
    def abstract double area()

    def String summary() {
        "area=" + area()
    }
}

class Rectangle extends Shape {
    val double width
    val double height

    new(double width, double height) {
        this.width = width
        this.height = height
    }

    override double area() {
        width * height
    }
}

class AbstractMethods {
    def static void main(String[] args) {
        val Shape shape = new Rectangle(4.0, 5.0)
        // new Shape() // compile error: cannot instantiate abstract class
        println(shape.summary()) // area=20.0
    }
}
