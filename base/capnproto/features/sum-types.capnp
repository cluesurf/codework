@0xe1a42a72b57c5b00;

struct Shape {
  union {
    circle @0 :Float64;
    rectangle :group {
      width @1 :Float64;
      height @2 :Float64;
    }
  }
}

interface Geometry {
  area @0 (shape :Shape) -> (value :Float64);
}

const sampleCircle :Shape = (circle = 2.0);
const sampleRectangle :Shape = (rectangle = (width = 3.0, height = 4.0));
const circleArea :Float64 = 12.56637;
const rectangleArea :Float64 = 12.0;
