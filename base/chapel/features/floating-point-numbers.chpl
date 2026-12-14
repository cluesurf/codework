proc circleArea(radius: real): real {
  return 3.141592653589793 * radius * radius;
}

const area = circleArea(2.5);
const posInf = 1.0 / 0.0;
const notANum = 0.0 / 0.0;

assert(isInf(posInf));
assert(isNan(notANum) && notANum != notANum);
writeln("area=", area, " inf=", posInf, " nan=", isNan(notANum));
