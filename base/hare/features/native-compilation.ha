// Compile directly to a standalone native machine-code binary via harec + QBE:
//   hare build -R -o hello native-compilation.ha
//   ./hello
use fmt;

export fn main() void = {
	fmt::println("Hello, Ada!")!;
};
