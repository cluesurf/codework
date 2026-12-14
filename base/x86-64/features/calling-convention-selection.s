section .text
    global addIntegers

; C ABI (SysV AMD64): edi = left (int32), esi = right (int32), eax = return
; addIntegers(19, 23) returns 42 across the C ABI boundary
addIntegers:
    lea eax, [rdi + rsi]
    ret
