#version 3.7;
#declare CircleArea = function(Radius) {
  3.141592653589793 * Radius * Radius
};
#declare Area = CircleArea(2.5);
// POV-Ray traps zero denominators at parse time instead of producing Inf/NaN
#debug concat("area=", str(Area, 0, 15), "\n")
