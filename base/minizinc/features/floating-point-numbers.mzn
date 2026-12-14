% Double-precision floating-point arithmetic with explicit `infinity` bounds.
function float: circle_area(float: radius) =
  3.141592653589793 * radius * radius;

float: area = circle_area(2.5);
float: positive_infinity = infinity;
bool: finite_area = area < positive_infinity;

% Division by zero (1.0 / 0.0 or 0.0 / 0.0) raises an evaluation error in MiniZinc.
constraint assert(finite_area, "area must be finite");

solve satisfy;
output [
  "circle_area(2.5) = ", show(area), "\n",
  "positive_infinity = ", show(positive_infinity), "\n",
  "area < infinity -> ", show(finite_area), "\n"
];
