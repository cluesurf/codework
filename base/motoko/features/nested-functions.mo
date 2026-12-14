import Float "mo:base/Float";

func hypotenuse(width : Float, height : Float) : Float {
  func square(value : Float) : Float {
    value * value
  };
  Float.sqrt(square(width) + square(height))
};

assert (hypotenuse(3.0, 4.0) == 5.0);
assert (hypotenuse(5.0, 12.0) == 13.0);
