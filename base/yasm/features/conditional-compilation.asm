BITS 64
section .rodata
%ifdef WIN64
sep_str: db "\", 0
%else
sep_str: db "/", 0
%endif

section .text
global platform_sep
platform_sep:
    lea rax, [rel sep_str]
    ret
