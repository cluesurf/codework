// Compile object or shared library to inspect exported symbol "math_sum_v1".
package mathlib

@(export, link_name = "math_sum_v1")
compute_total :: proc "c" (a, b: i32) -> i32 {
	return a + b
}
