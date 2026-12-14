class Rectangle {
  pub width: num;
  pub height: num;
  pub area: num;

  new(width: num, height: num) {
    if width <= 0 || height <= 0 {
      throw "dimensions must be positive";
    }
    this.width = width;
    this.height = height;
    this.area = width * height;
  }
}

let rect = new Rectangle(3, 6);
assert(rect.area == 18);
