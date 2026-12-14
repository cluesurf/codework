section .text
%macro DEFINE_FIRST_OR_DEFAULT 2
global first_or_default_%1
first_or_default_%1:
    test rsi, rsi
    jz .empty
    mov rax, %2 [rdi]
    ret
.empty:
    mov rax, rdx
    ret
%endmacro

DEFINE_FIRST_OR_DEFAULT i64, qword
DEFINE_FIRST_OR_DEFAULT str, qword
