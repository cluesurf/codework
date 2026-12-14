; Compare binary, octal, and hexadecimal representations of 42
check_radices:
    mov eax, 0b101010
    mov ebx, 0o52
    mov ecx, 0x2A
    cmp eax, ebx
    jne .mismatch
    cmp eax, ecx
    jne .mismatch
    ret                 ; returns 42 when all three match
.mismatch:
    xor eax, eax
    ret
