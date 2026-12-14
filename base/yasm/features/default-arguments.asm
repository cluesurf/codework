BITS 64
%macro GREET 1-2 '!'
    db "Hello, ", %1, %2, 0
%endmacro

section .rodata
greet_default: GREET "Ada"
greet_custom:  GREET "Ada", '?'

section .text
global get_default_greet
get_default_greet:
    lea rax, [rel greet_default]
    ret
