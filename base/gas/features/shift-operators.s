.text
.globl shift_ops
shift_ops:
    mov $3, %eax
    shl $2, %eax
    mov $-16, %ecx
    sar $2, %ecx
    mov $-16, %edx
    shr $2, %edx
    ret
