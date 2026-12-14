import Float "mo:base/Float";

type Shape = {
  #circle : Float;
  #rect : (Float, Float);
};

func area(shape : Shape) : Float {
  switch (shape) {
    case (#circle(radius)) { 3.141592653589793 * radius * radius };
    case (#rect(width, height)) { width * height };
  }
};

assert (area(#rect(3.0, 4.0)) == 12.0);
assert (Float.abs(area(#circle(2.0)) - 12.56637) < 0.0001);
