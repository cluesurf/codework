function circleArea (radius : real8) : real8
    result 3.141592653589793 * radius * radius
end circleArea

put circleArea (2.5)
% Turing traps 1.0 / 0.0 and 0.0 / 0.0 at runtime rather than silently yielding NaN
var eps : real8 := 1.0e-12
put "near-zero ratio: ", 1.0 / eps
