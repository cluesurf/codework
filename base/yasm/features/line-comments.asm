BITS 64
section .text
; Doubles the 64-bit integer passed in rdi and returns it in rax.
global double_value
double_value:
    lea rax, [rdi + rdi] ; multiply n by 2
    ret
