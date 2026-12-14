BITS 64
%macro DECLARE_COUNTER 1
counter_%+%1: dq 0
%endmacro

section .data
DECLARE_COUNTER hits

section .text
global bump_hits
bump_hits:
    inc qword [rel counter_hits]
    mov rax, [rel counter_hits]
    ret
