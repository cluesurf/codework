% IEEE-754 double-precision arithmetic with isinf and isnan checks
define circle_area(radius)
{
   return 3.141592653589793 * radius * radius;
}

variable area = circle_area(2.5);
variable pos_inf = 1.0 / 0.0;
variable not_a_num = 0.0 / 0.0;

vmessage("area=%.15f", area);
vmessage("isinf=%d isnan=%d nan_ne=%d", isinf(pos_inf), isnan(not_a_num), not_a_num != not_a_num);
