# Build as shared library: mojo build --emit shared-lib multiply.mojo -o libmultiply.so
# C caller invokes dlsym(handle, "multiplyValues")(6, 7) -> 42.
from std.ffi import c_int


@export("multiplyValues")
fn multiply_values(a: c_int, b: c_int) abi("C") -> c_int:
    return a * b
