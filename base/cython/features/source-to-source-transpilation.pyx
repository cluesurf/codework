# cython: language_level=3
# Transpile Cython source into readable C source and an annotated HTML report:
#   cython -3 -a greet.pyx -o greet.c
#   cc -O2 -shared -fPIC greet.c -o greet$(python3-config --extension-suffix) $(python3-config --includes)

cpdef str greet(str name):
    return f"Hello, {name}!"


print(greet("Ada"))
