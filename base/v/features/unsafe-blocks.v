fn read_unchecked(items []int, index int) int {
	// Indexing a raw pointer outside an unsafe block is a compile-time error in V.
	return unsafe {
		pointer := &int(items.data)
		pointer[index]
	}
}

fn main() {
	println(read_unchecked([10, 20, 30], 2))
}
