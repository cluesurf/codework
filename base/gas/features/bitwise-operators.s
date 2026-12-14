.text
.globl bitwise_ops
bitwise_ops:
    mov $0b1100, %eax
    and $0b1010, %eax
    mov $0b1100, %ecx
    or  $0b1010, %ecx
    mov $0b1100, %edx
    xor $0b1010, %edx
    mov $0b1100, %esi
    not %esi
    and $0b1111, %esi
    ret
