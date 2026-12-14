class Rectangle {
  var _width : int as readonly Width
  var _height : int as readonly Height
  var _area : int as readonly Area

  construct(width : int, height : int) {
    if (width <= 0 || height <= 0) {
      throw new IllegalArgumentException("width and height must be positive")
    }
    _width = width
    _height = height
    _area = width * height
  }
}

var rect = new Rectangle(3, 6)
print("${rect.Width}x${rect.Height} area=${rect.Area}")
