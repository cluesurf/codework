library "abstract_methods";
import Cpp library "<string>";

abstract class Shape {
  abstract fn Area[self: Self]() -> f64;

  fn Summary[self: Self]() -> Cpp.std.string {
    return Cpp.std.string("area=") + Cpp.std.to_string(self.Area());
  }
}

class Rectangle {
  extend base: Shape;
  var width: f64;
  var height: f64;

  impl fn Area[self: Self]() -> f64 {
    return self.width * self.height;
  }
}

// Instantiating abstract class Shape directly is rejected at compile time.
fn RectangleSummary() -> Cpp.std.string {
  let rectangle: Rectangle = {.width = 4.0, .height = 5.0};
  return rectangle.Summary();
}
