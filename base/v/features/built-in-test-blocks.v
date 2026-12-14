// Save as add_test.v and run with zero external framework: v test add_test.v
fn add(a int, b int) int {
	return a + b
}

fn test_adds_integers() {
	assert add(2, 3) == 5
}
