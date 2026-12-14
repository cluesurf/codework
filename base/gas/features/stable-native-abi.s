.text
.globl luminance
.type luminance, @function
luminance:
    movzbl %dil, %eax
    mov %edi, %ecx
    shr $8, %ecx
    movzbl %cl, %ecx
    add %ecx, %eax
    mov %edi, %edx
    shr $16, %edx
    movzbl %dl, %edx
    add %edx, %eax
    xor %edx, %edx
    mov $3, %ecx
    div %ecx
    ret
.size luminance, . - luminance
