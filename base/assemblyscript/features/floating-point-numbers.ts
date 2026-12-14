export function circleArea(radius: f64): f64 {
  return 3.141592653589793 * radius * radius;
}

const area: f64 = circleArea(2.5);
const positiveInfinity: f64 = 1.0 / 0.0;
const indeterminate: f64 = 0.0 / 0.0;

assert(abs<f64>(area - 19.634954084936208) < 1e-12);
assert(positiveInfinity == Infinity);
assert(isNaN<f64>(indeterminate) && indeterminate != indeterminate);
