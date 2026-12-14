# define_external binds a native C library symbol across Maple's foreign function interface.
c_abs := define_external(
    'abs',
    'value'::integer[4],
    'RETURN'::integer[4],
    'LIB' = "libc.so.6"
):

print(c_abs(-42)); # 42
print(c_abs(17));  # 17
