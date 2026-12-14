# Build shared library: gcc -shared -fPIC multiply.s -o libmultiply.so
.text
.globl multiply_values
.type multiply_values, @function
multiply_values:
    imul %esi, %edi
    mov %edi, %eax
    ret
.size multiply_values, . - multiply_values
