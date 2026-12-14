// Cross-compile from one host:
//   c3c compile --target linux-x64 -o hello-linux built-in-cross-compilation.c3
//   c3c compile --target macos-aarch64 -o hello-macos built-in-cross-compilation.c3
module built_in_cross_compilation;

import std::io;

fn int main()
{
	io::printn("Hello, Ada!");
	return 0;
}
