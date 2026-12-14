; Compare binary, octal, and hexadecimal representations of 42
check_radix:
    mov eax, 0b101010       ; binary 42
    mov ecx, 0o52           ; octal 42
    mov edx, 0x2A           ; hexadecimal 42
    cmp eax, ecx
    jne .mismatch
    cmp eax, edx
    jne .mismatch
    mov eax, 1              ; all three equal 42
    ret
.mismatch:
    xor eax, eax
    ret
