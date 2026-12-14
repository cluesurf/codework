@0x87d1288b2b256d09;

struct Shape {
  kind :union {
    circle :group {
      radius @0 :Float64;
    }
    rect :group {
      width @1 :Float64;
      height @2 :Float64;
    }
  }
}

interface ShapeArea {
  area @0 (shape :Shape) -> (result :Float64);
}

const circleShape :Shape = (kind = (circle = (radius = 2.0)));
const rectShape :Shape = (kind = (rect = (width = 3.0, height = 4.0)));
