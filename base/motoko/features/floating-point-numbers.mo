import Float "mo:base/Float";

func circleArea(radius : Float) : Float {
  3.141592653589793 * radius * radius
};

let area : Float = circleArea(2.5);
let infinity : Float = 1.0 / 0.0;
let notANumber : Float = 0.0 / 0.0;

assert (Float.abs(area - 19.634954084936208) < 1.0e-12);
assert (infinity > 1.0e308);
assert (Float.isNaN(notANumber) and notANumber != notANumber);
