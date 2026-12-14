.text
.globl inspect_bits
inspect_bits:
    popcnt %edi, %eax
    lzcnt %edi, %ecx
    mov %edi, %edx
    rol $4, %edx
    ret
