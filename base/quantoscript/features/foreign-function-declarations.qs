# Foreign C function binding resolved against libc through QuantoScript's C99 FFI:
from "ffi/libc.qs" import abs

print(abs(-42))
print(abs(17))
