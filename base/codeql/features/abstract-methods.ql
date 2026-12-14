abstract class Shape extends string {
  abstract float area();
  string summary() { result = "area=" + this.area().toString() }
}

class Rectangle extends Shape {
  Rectangle() { this = "rect-4x5" }
  override float area() { result = 4.0 * 5.0 }
}

from Rectangle r
select r.summary()
