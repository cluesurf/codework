.section .text
.globl shift_demo
shift_demo:
    movl $3, %eax
    shll $2, %eax               # 3 << 2 == 12
    movl $-16, %ecx
    sarl $2, %ecx               # arithmetic -16 >> 2 == -4
    movl $-16, %edx
    shrl $2, %edx               # logical unsigned >> 2 == 1073741820
    ret
