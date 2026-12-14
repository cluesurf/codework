#include <stdlib.h>

fn C.abs(value int) int

fn c_abs(value i32) i32 {
	return i32(C.abs(int(value)))
}

fn main() {
	println(c_abs(-42))
	println(c_abs(17))
}
