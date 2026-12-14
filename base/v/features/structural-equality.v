struct Node {
	label  string
	values []int
}

fn main() {
	first := Node{ label: 'a', values: [1, 2] }
	second := Node{ label: 'a', values: [1, 2] }
	third := Node{ label: 'a', values: [1, 3] }
	println(first == second)
	println(first == third)
}
