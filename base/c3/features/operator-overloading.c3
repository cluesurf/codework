module operator_overloading;

import std::io;

struct Vec2
{
	double x;
	double y;
}

fn Vec2 Vec2.add(self, Vec2 other) @operator(+)
{
	return { self.x + other.x, self.y + other.y };
}

fn void main()
{
	Vec2 a = { 1.0, 2.0 };
	Vec2 b = { 3.0, 4.0 };
	Vec2 sum = a + b;
	io::printfn("Vec2(%.0f, %.0f)", sum.x, sum.y);
}
