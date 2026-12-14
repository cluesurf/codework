BITS 64
default rel
section .text
global multiply_values:function
multiply_values:
    mov eax, edi
    imul eax, esi
    ret
