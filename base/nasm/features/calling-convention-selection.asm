; System V AMD64 C ABI: args in edi, esi; return in eax
section .text
global add_integers
add_integers:
    lea eax, [rdi + rsi]
    ret
