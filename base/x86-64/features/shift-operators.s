section .text
    global shift_demo

; Stores 3<<2 (12), -16>>2 (-4), (uint32)-16>>>2 (1073741820) into [rdi]
shift_demo:
    mov eax, 3
    shl eax, 2                  ; 12
    mov [rdi + 0], eax
    mov eax, -16
    sar eax, 2                  ; arithmetic right shift -> -4
    mov [rdi + 4], eax
    mov eax, -16
    shr eax, 2                  ; logical unsigned right shift -> 1073741820
    mov [rdi + 8], eax
    ret
