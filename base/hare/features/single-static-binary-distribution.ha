// Hare produces fully static executables by default (zero shared-library deps):
//   hare build -R -o hello single-static-binary-distribution.ha
//   ldd ./hello
//   ./hello
use fmt;

export fn main() void = {
	fmt::println("Hello, Ada!")!;
};
