fn circleArea(radius: Float) -> Float {
  return 3.141592653589793 * radius * radius;
}

let area: Float = circleArea(2.5); // 19.634954084936208
let overflow: Float = 1.0 / 0.0;   // Infinity
let invalid: Float = 0.0 / 0.0;    // NaN
let nanEqualsSelf: Bool = invalid == invalid; // false
