// Build shared library: c3c dynamic-lib -o mathlib dynamic-shared-library-export.c3
module dynamic_shared_library_export;

fn int multiply_values(int a, int b) @export("multiplyValues")
{
	return a * b;
}
