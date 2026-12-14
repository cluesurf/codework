import Float "mo:base/Float";

type Shape = {
  #circle : { radius : Float };
  #rect : { width : Float; height : Float };
};

func area(shape : Shape) : Float {
  switch (shape) {
    case (#circle({ radius })) { 3.141592653589793 * radius * radius };
    case (#rect({ width; height })) { width * height };
  }
};

assert (Float.abs(area(#circle({ radius = 2.0 })) - 12.56637) < 0.0001);
assert (area(#rect({ width = 3.0; height = 4.0 })) == 12.0);
