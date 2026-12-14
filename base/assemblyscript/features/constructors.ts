export class Rectangle {
  width: i32;
  height: i32;
  area: i32;

  constructor(width: i32, height: i32) {
    assert(width > 0 && height > 0, "dimensions must be positive");
    this.width = width;
    this.height = height;
    this.area = width * height;
  }
}

const rectangle = new Rectangle(3, 6);
assert(rectangle.width == 3 && rectangle.height == 6 && rectangle.area == 18);
// new Rectangle(-1, 4) traps with an assertion error during construction.
