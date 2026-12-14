module floating_point_numbers;

import std::io;
import std::math;

fn double circle_area(double radius)
{
	return 3.141592653589793 * radius * radius;
}

fn void main()
{
	double area = circle_area(2.5);
	double zero = 0.0;
	double pos_inf = 1.0 / zero;
	double not_a_num = zero / zero;
	io::printfn("area=%.15f inf=%f is_nan=%s",
		area,
		pos_inf,
		math::is_nan(not_a_num) ? "true" : "false");
}
