// FAUST floating-point signals follow IEEE-754 (`-single` 32-bit or `-double` 64-bit).
pi = 3.141592653589793;
circleArea(radius) = pi * float(radius) * float(radius);

// Runtime control initialized to 0.0 demonstrates IEEE-754 Infinity and NaN
zero = hslider("zero", 0.0, 0.0, 1.0, 0.01);
positiveInfinity = 1.0 / zero;
notANumber = zero / zero;
isNotANumber = notANumber != notANumber;

// circleArea(2.5) -> 19.634954084936208, positiveInfinity -> Inf, isNotANumber -> 1
process = circleArea(2.5), positiveInfinity, isNotANumber;
