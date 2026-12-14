class Rectangle {
  final int width;
  final int height;
  final int area;

  Rectangle(this.width, this.height) : area = width * height {
    if (width <= 0 || height <= 0) {
      throw ArgumentError('width and height must be positive');
    }
  }
}

void main() {
  final box = Rectangle(3, 6);
  print('width=${box.width} height=${box.height} area=${box.area}');
  try {
    Rectangle(-1, 4);
  } on ArgumentError catch (error) {
    print(error.message);
  }
}
