BITS 64
%macro SHOW_EXPR 2
%defstr %1_text %2
%1_str: db %1_text, 0
%1_val: dq (%2)
%endmacro

section .rodata
SHOW_EXPR demo, 2 + 3

section .text
global get_demo_expr
get_demo_expr:
    lea rax, [rel demo_str]
    mov rdx, [rel demo_val]
    ret
