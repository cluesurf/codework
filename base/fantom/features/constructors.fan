class Rectangle {
  const Int width
  const Int height
  const Int area

  new make(Int width, Int height) {
    if (width <= 0 || height <= 0) {
      throw ArgErr("dimensions must be positive")
    }
    this.width = width
    this.height = height
    this.area = width * height
  }
}

class Constructors {
  static Void main() {
    rect := Rectangle(3, 6)
    echo("${rect.width}x${rect.height}=${rect.area}")
    try { Rectangle(-1, 4) } catch (ArgErr err) { echo(err.msg) }
  }
}
