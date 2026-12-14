proc validatePositive(width: int, height: int) throws {
  if width <= 0 || height <= 0 then
    throw new owned IllegalArgumentError("width and height must be positive");
}

class Rectangle {
  var width, height, area: int;
  proc init(width: int, height: int) throws {
    this.width = width;
    this.height = height;
    this.area = width * height;
    init this;
    validatePositive(width, height);
  }
}

const valid = try! new Rectangle(3, 6);
assert(valid.width == 3 && valid.height == 6 && valid.area == 18);
var rejected = false;
try {
  const invalid = new Rectangle(-1, 4);
} catch e: IllegalArgumentError {
  rejected = true;
}
assert(rejected);
writeln("area=", valid.area, " rejected=", rejected);
