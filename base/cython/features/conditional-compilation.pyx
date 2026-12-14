# cython: language_level=3

IF UNAME_SYSNAME == "Windows":
    cpdef str platform_sep():
        return "\\"
ELSE:
    cpdef str platform_sep():
        return "/"


print(platform_sep())
