// Power Fx Float uses 64-bit IEEE-754 binary floating-point arithmetic
circleArea(radius: Float): Float =
    Float(3.141592653589793) * radius * radius;

area = circleArea(Float(2.5)); // 19.634954084936208

// Power Fx traps 1.0 / 0.0 and 0.0 / 0.0 as first-class Div0 error values
divZeroIsError = IsError(Float(1.0) / Float(0.0));      // true (ErrorKind.Div0)
zeroOverZeroIsError = IsError(Float(0.0) / Float(0.0)); // true (ErrorKind.Div0)
