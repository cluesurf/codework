%macro SUM_ALL 1-*
    xor rax, rax
    %rep %0
        add rax, %1
        %rotate 1
    %endrep
%endmacro

section .text
global sum_four
sum_four:
    SUM_ALL 1, 2, 3, 4
    ret
