%macro SHOW_EXPR 1
    %defstr expr_str %1
section .rodata
%%label: db expr_str, 0
section .text
    lea rax, [rel %%label]
    mov rdx, (%1)
%endmacro

section .text
global show_sum
show_sum:
    SHOW_EXPR 2 + 3
    ret
