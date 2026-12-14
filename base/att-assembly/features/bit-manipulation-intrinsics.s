.section .text
.globl inspect_bits
inspect_bits:
    popcntl %edi, %eax          # popcount(0x000000F5) == 6
    lzcntl %edi, %edx           # leadingZeros(0x000000F5) == 24
    movl %edi, %ecx
    roll $4, %ecx               # rotateLeft(0x000000F5, 4) == 0x00000F50
    ret
