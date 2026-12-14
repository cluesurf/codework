// Run tests directly via: c3c test built-in-test-blocks.c3
module built_in_test_blocks;

fn int add(int a, int b)
{
	return a + b;
}

fn void test_adds_integers() @test
{
	assert(add(2, 3) == 5);
}
