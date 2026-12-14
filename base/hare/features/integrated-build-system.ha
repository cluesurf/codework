// Hare's built-in toolchain resolves directory modules and build tags directly:
//   hare build -R -o greet-cli ./cmd/greet-cli
//   ./greet-cli
use fmt;

export fn main() void = {
	fmt::println("Hello from greet-cli!")!;
};
