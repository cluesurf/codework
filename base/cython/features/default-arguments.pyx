# cython: language_level=3

cpdef str greet(str name, str punctuation="!"):
    return f"Hello, {name}{punctuation}"


print(greet("Ada"))
print(greet("Ada", "?"))
