comment Compute circle area using IEEE binary floating-point arithmetic;
function circle_area radius;
  3.141592653589793 * radius * radius
end;

vars area pos_inf nan_val;
circle_area(2.5) -> area;
1.0 / 0.0 -> pos_inf;
0.0 / 0.0 -> nan_val;
area =>
pos_inf =>
nan_val /= nan_val =>
