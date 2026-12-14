.section .text
.globl checked_add_u8
checked_add_u8:
    movb %dil, %al
    addb %sil, %al              # sets CF on unsigned 8-bit overflow
    jc .Loverflow
    movzbl %al, %eax            # sum (e.g. 200 + 50 == 250)
    movl $1, %edx               # ok = 1
    ret
.Loverflow:
    xorl %eax, %eax
    xorl %edx, %edx             # ok = 0 (overflow on 250 + 10)
    ret
