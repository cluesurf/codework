%macro MAX_VALUE 2
    %if (%1) > (%2)
        mov rax, (%1)
    %else
        mov rax, (%2)
    %endif
%endmacro

section .text
global test_max_macros
test_max_macros:
    MAX_VALUE 10, 25
    mov rdx, rax
    MAX_VALUE 3 + 4, 6
    ret
