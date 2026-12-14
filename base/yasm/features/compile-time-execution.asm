BITS 64
%assign fact6 1
%assign i 1
%rep 6
    %assign fact6 fact6 * i
    %assign i i + 1
%endrep

section .rodata
factorial_six: dq fact6

section .text
global get_fact6
get_fact6:
    mov rax, [rel factorial_six]
    ret
