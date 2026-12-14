library "constructors";
import Cpp library "<cstdlib>";

class Rectangle {
  var width: i32;
  var height: i32;
  var area: i32;

  fn Make(width: i32, height: i32) -> Rectangle {
    if (width <= 0 or height <= 0) {
      Cpp.std.abort();
    }
    returned var created: Rectangle = {
      .width = width,
      .height = height,
      .area = width * height,
    };
    return var;
  }
}

fn VerifyConstructor() -> (i32, i32, i32) {
  let rectangle: Rectangle = Rectangle.Make(3, 6);
  return (rectangle.width, rectangle.height, rectangle.area);
}
