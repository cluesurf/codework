let circleArea = (radius: num): num => {
  return 3.141592653589793 * radius * radius;
};

let area = circleArea(2.5);
let posInf = 1.0 / 0.0;
let notNum = 0.0 / 0.0;

assert(area > 19.6349 && area < 19.6350);
assert(posInf > 1000000000.0);
assert(notNum != notNum);
