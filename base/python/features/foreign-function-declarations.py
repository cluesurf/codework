import ctypes
import ctypes.util

libc_path = ctypes.util.find_library("c")
libc = ctypes.CDLL(libc_path)

c_abs = libc.abs
c_abs.argtypes = [ctypes.c_int32]
c_abs.restype = ctypes.c_int32

print(c_abs(-42))
print(c_abs(17))
