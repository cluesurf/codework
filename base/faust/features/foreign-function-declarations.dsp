// Declare an external C function from <stdlib.h> using FAUST's `ffunction` primitive.
c_abs = ffunction(int abs(int), "<stdlib.h>", "");

// Calls libc `abs` across the C FFI boundary: c_abs(-42) -> 42, c_abs(17) -> 17
process = c_abs(-42), c_abs(17);
