import Float "mo:base/Float";

type Shape = {
  #circle : Float;
  #rectangle : (Float, Float);
};

func area(shape : Shape) : Float {
  switch (shape) {
    case (#circle(radius)) { 3.141592653589793 * radius * radius };
    case (#rectangle(width, height)) { width * height };
  }
};

assert (Float.abs(area(#circle(2.0)) - 12.56637) < 0.0001);
assert (area(#rectangle(3.0, 4.0)) == 12.0);
