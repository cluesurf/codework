; System V AMD64 C calling convention: edi=left, esi=right, eax=return
section .text
    global addIntegers

addIntegers:
    lea eax, [rdi + rsi]            ; addIntegers(19, 23) => 42
    ret
