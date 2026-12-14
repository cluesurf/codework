class Rectangle {
  construct new(width, height) {
    if (width <= 0 || height <= 0) Fiber.abort("dimensions must be positive")
    _width = width
    _height = height
    _area = width * height
  }
  area { _area }
}

System.print(Rectangle.new(3, 6).area)
var invalid = Fiber.new { Rectangle.new(-1, 4) }
invalid.try()
System.print(invalid.error)
