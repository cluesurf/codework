BITS 64
%macro MAX_VALUE 2
    mov rax, (%1)
    mov rdx, (%2)
    cmp rax, rdx
    cmovl rax, rdx
%endmacro

section .text
global eval_max_pair
eval_max_pair:
    MAX_VALUE 10, 25
    mov rcx, rax
    MAX_VALUE 3 + 4, 6
    add rax, rcx
    ret
