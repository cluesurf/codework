.section .text
.globl bitwise_demo
bitwise_demo:
    movl $0b1100, %r8d          # maskA = 12
    movl $0b1010, %r9d          # maskB = 10
    movl %r8d, %eax
    andl %r9d, %eax             # AND = 0b1000 (8)
    movl %r8d, %ecx
    orl %r9d, %ecx              # OR  = 0b1110 (14)
    movl %r8d, %edx
    xorl %r9d, %edx             # XOR = 0b0110 (6)
    movl %r8d, %esi
    notl %esi
    andl $0b1111, %esi          # 4-bit NOT = 0b0011 (3)
    ret
