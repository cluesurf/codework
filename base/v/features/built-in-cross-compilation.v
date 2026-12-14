// Cross-compile from one host toolchain using built-in OS and architecture flags:
// v -os linux -arch amd64 -o hello-linux hello.v
// v -os macos -arch arm64 -o hello-macos hello.v
fn main() {
	println('Hello, Ada!')
}
