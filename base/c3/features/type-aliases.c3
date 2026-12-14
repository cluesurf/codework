module type_aliases;

import std::io;
import std::math;

alias Point2D = double[2];

fn double manhattan(Point2D point)
{
	return math::abs(point[0]) + math::abs(point[1]);
}

fn void main()
{
	double[2] coords = { 3.0, 4.0 };
	io::printfn("%.1f", manhattan(coords));
}
