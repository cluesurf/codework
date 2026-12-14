// Build shared library: odin build . -build-mode:shared -out:libmath.dylib
package mathlib

@(export)
multiply_values :: proc "c" (a, b: i32) -> i32 {
	return a * b
}
