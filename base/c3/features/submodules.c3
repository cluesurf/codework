module math;

fn int square(int x) => x * x;

module math::test;

import std::io;

fn void test_square() @test
{
	assert(math::square(5) == 25);
	io::printn("math::test passed");
}
