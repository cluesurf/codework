.section .text
.globl wrapping_u8
wrapping_u8:
    movb $250, %al
    addb $10, %al               # wraps mod 256 to 4
    movb $2, %dl
    subb $5, %dl                # wraps mod 256 to 253
    movzbl %al, %eax
    movzbl %dl, %edx
    ret
