.text
.globl touch_status_register
touch_status_register:
    movl $0x1, (%rdi)
    movl $0x2, (%rdi)
    movl (%rdi), %eax
    movl (%rdi), %edx
    ret
