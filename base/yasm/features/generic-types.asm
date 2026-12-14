BITS 64
section .text

%macro FIRST_OR_DEFAULT 3
; %1 = symbol name, %2 = element load size (qword/dword), %3 = reg
global %1
%1:
    test rsi, rsi
    jz .empty
    mov %3, %2 [rdi]
    ret
.empty:
    mov %3, rdx
    ret
%endmacro

FIRST_OR_DEFAULT first_or_default_i64, qword, rax
FIRST_OR_DEFAULT first_or_default_ptr, qword, rax
