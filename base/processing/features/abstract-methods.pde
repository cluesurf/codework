abstract class Shape {
  abstract float area();

  String summary() {
    return "area=" + area();
  }
}

class Rectangle extends Shape {
  float width, height;
  Rectangle(float w, float h) { width = w; height = h; }
  float area() { return width * height; }
}
