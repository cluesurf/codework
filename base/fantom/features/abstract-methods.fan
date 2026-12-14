abstract class Shape {
  abstract Float area()
  Str summary() { return "area=${area()}" }
}

class Rectangle : Shape {
  const Float width
  const Float height
  new make(Float width, Float height) {
    this.width = width
    this.height = height
  }
  override Float area() { return width * height }
}

class AbstractMethods {
  static Void main() {
    echo(Rectangle(4.0f, 5.0f).summary())
  }
}
