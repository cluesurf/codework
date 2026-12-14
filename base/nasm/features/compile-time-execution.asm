%assign FACT6 1
%assign i 2
%rep 5
    %assign FACT6 FACT6 * i
    %assign i i + 1
%endrep

section .rodata
fact6_value: dq FACT6

section .text
global get_fact6
get_fact6:
    mov rax, [rel fact6_value]
    ret
