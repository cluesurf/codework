.equ TOTAL, 10 + \
  20 + \
  30

.text
.globl read_total
read_total:
    mov $TOTAL, %rax
    ret
