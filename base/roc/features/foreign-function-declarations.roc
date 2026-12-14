# Workaround: Roc isolates C FFI inside platform `hosted` modules rather than
# raw `extern` declarations. The native host implements `roc_fx_c_abs` via libc `abs`.
hosted Libc
    exposes [c_abs]
    imports []

c_abs : I32 -> I32

# Callers import `pf.Libc` to invoke the linked libc symbol across the host boundary:
# Libc.c_abs(-42i32) -> 42i32
# Libc.c_abs(17i32)  -> 17i32
