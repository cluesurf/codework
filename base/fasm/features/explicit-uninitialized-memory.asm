format ELF64
public sum_scratch_bytes

section '.text' executable
sum_scratch_bytes:
    sub rsp, 8                      ; uninitialized stack scratch, no zero-fill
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
    add eax, ecx                    ; returns 10
    add rsp, 8
    ret
