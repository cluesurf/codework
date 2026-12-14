; Doubles the 64-bit integer passed in rdi.
section .text
global double_value
double_value:
    mov rax, rdi
    shl rax, 1      ; multiply n by 2
    ret             ; return 2 * n in rax
