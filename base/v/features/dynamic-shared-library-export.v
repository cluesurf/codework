// Compile as a shared library:
// v -shared -o libmultiply.so dynamic-shared-library-export.v
module multiply

@[export: 'multiplyValues']
pub fn multiply_values(a i32, b i32) i32 {
	return a * b
}
