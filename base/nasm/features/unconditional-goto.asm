section .text
global process
process:
    xor eax, eax
    test rdi, rdi
    jz .cleanup
    test rsi, rsi
    jz .cleanup
    mov eax, 1
.cleanup:
    or eax, 0x100
    ret
