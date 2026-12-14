; Shared library build: nasm -f elf64 mul.asm && ld -shared mul.o -o libmul.so
default rel
section .text
global multiply_values:function
multiply_values:
    mov eax, edi
    imul eax, esi
    ret
