class Rectangle(initialWidth : Int, initialHeight : Int) {
  assert (initialWidth > 0 and initialHeight > 0);

  public let width : Int = initialWidth;
  public let height : Int = initialHeight;
  public let area : Int = initialWidth * initialHeight;
};

let box = Rectangle(3, 6);
assert (box.width == 3 and box.height == 6 and box.area == 18);
// Rectangle(-1, 4) traps during construction because initialWidth <= 0.
