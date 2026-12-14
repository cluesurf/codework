section .bss
    scratch resb 4          ; uninitialized 4-byte reservation

section .text
fill_and_sum:
    mov byte [scratch + 0], 1
    mov byte [scratch + 1], 2
    mov byte [scratch + 2], 3
    mov byte [scratch + 3], 4
    movzx eax, byte [scratch + 0]
    movzx edx, byte [scratch + 1]
    add eax, edx
    movzx edx, byte [scratch + 2]
    add eax, edx
    movzx edx, byte [scratch + 3]
    add eax, edx            ; returns 10
    ret
