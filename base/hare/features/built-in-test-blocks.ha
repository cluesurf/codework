// Run directly with: hare test
export fn add(a: int, b: int) int = a + b;

@test fn adds_integers() void = {
	assert(add(2, 3) == 5);
	assert(add(-4, 4) == 0);
};
