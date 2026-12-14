section .text
    global sum_uninit_scratch

sum_uninit_scratch:
    sub rsp, 16                 ; uninitialized scratch buffer (no zero-fill)
    mov byte [rsp + 0], 1
    mov byte [rsp + 1], 2
    mov byte [rsp + 2], 3
    mov byte [rsp + 3], 4
    movzx eax, byte [rsp + 0]
    movzx ecx, byte [rsp + 1]
    add eax, ecx
    movzx ecx, byte [rsp + 2]
    add eax, ecx
    movzx ecx, byte [rsp + 3]
    add eax, ecx                ; returns 10
    add rsp, 16
    ret
