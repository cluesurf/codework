// Build with manual memory management: v -gc none manual-deallocation.v
fn sum_manual_heap() int {
	count := 4
	mut pointer := unsafe { &int(malloc(isize(count) * isize(sizeof(int)))) }
	unsafe {
		pointer[0] = 5
		pointer[1] = 10
		pointer[2] = 15
		pointer[3] = 20
	}
	mut total := 0
	for index in 0 .. count {
		total += unsafe { pointer[index] }
	}
	unsafe {
		free(pointer)
		pointer = nil
	}
	return total
}

fn main() {
	println(sum_manual_heap())
}
