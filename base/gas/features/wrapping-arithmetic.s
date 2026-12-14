.text
.globl wrapping_u8
wrapping_u8:
    mov $250, %al
    add $10, %al
    movzbl %al, %eax
    mov $2, %dl
    sub $5, %dl
    movzbl %dl, %edx
    ret
