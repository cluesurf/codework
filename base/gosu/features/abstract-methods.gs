abstract class Shape {
  abstract function area() : double

  function summary() : String {
    return "area=${area()}"
  }
}

class Rectangle extends Shape {
  var _width : double
  var _height : double

  construct(width : double, height : double) {
    _width = width
    _height = height
  }

  override function area() : double {
    return _width * _height
  }
}

print(new Rectangle(4.0, 5.0).summary())
// new Shape() // compile error: cannot instantiate abstract class
