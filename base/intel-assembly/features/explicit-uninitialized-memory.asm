; Reserve uninitialized stack storage without zero-initialization
scratch_sum:
    sub rsp, 16                     ; uninitialized scratch buffer
    mov byte ptr [rsp + 0], 1
    mov byte ptr [rsp + 1], 2
    mov byte ptr [rsp + 2], 3
    mov byte ptr [rsp + 3], 4
    movzx eax, byte ptr [rsp + 0]
    movzx ecx, byte ptr [rsp + 1]
    add eax, ecx
    movzx ecx, byte ptr [rsp + 2]
    add eax, ecx
    movzx ecx, byte ptr [rsp + 3]
    add eax, ecx                    ; returns 10
    add rsp, 16
    ret
