BITS 64
%macro CHECK_DIVIDES 2
%if ((%2) % (%1)) == 0
    mov eax, 1
%else
    xor eax, eax
%endif
%endmacro

section .text
global check_divides
check_divides:
    CHECK_DIVIDES 3, 12
    ret
