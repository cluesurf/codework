// Compile directly to a native executable: c3c compile -O3 -o hello native-compilation.c3
module native_compilation;

import std::io;

fn int main()
{
	io::printn("Hello, Ada!");
	return 0;
}
