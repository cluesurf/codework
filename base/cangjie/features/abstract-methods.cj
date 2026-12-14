abstract class Shape {
    public func area(): Float64

    public func summary(): String {
        return "area=${area()}"
    }
}

class Rectangle <: Shape {
    public Rectangle(public let width: Float64, public let height: Float64) {}

    public override func area(): Float64 {
        return this.width * this.height
    }
}

main() {
    let rect = Rectangle(4.0, 5.0)
    // let base = Shape() // compile error: cannot instantiate abstract class
    println(rect.summary())
}
