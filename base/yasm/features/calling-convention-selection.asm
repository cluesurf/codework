BITS 64
extern invoke_c_callback
section .text
global add_integers
add_integers:
    lea eax, [edi + esi]
    ret

global pass_to_c
pass_to_c:
    lea rdi, [rel add_integers]
    mov esi, 19
    mov edx, 23
    jmp invoke_c_callback
