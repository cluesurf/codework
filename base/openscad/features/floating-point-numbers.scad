// IEEE-754 double-precision arithmetic and inf / nan behavior
function circle_area(radius) =
  3.141592653589793 * radius * radius;

area = circle_area(2.5);
pos_inf = 1.0 / 0.0;
not_num = 0.0 / 0.0;
echo(area, pos_inf, not_num, not_num != not_num);
