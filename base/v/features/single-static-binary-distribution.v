// Build a single statically linked executable with zero shared-library dependencies:
// v -prod -cflags -static -o hello single-static-binary-distribution.v
fn main() {
	println('Hello, Ada!')
}
