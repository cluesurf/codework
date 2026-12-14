-- Emit C ABI library exporting `futhark_entry_multiply_values` and link as .so:
--   futhark c --library dynamic-shared-library-export.fut -o multiply_lib
--   cc -O2 -shared -fPIC multiply_lib.c -o libmultiply.so
entry multiply_values (a: i32) (b: i32) : i32 =
  a * b

entry main : i32 =
  multiply_values 6 7
