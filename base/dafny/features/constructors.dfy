class Rectangle {
  const width: int
  const height: int
  const area: int

  constructor(w: int, h: int)
    requires w > 0 && h > 0
    ensures width == w && height == h && area == w * h
  {
    width := w;
    height := h;
    area := w * h;
  }
}

method Main() {
  var rect := new Rectangle(3, 6);
  assert rect.width == 3 && rect.height == 6 && rect.area == 18;
  // new Rectangle(-1, 4) is rejected statically by the constructor precondition.
  print rect.width, "x", rect.height, "=", rect.area, "\n";
}
