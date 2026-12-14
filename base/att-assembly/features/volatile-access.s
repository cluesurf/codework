.section .text
.globl touch_status_register
touch_status_register:
    # Assembly memory ops emit verbatim with no compiler coalescing
    movl $0x1, (%rdi)           # write 1 to status_register
    movl $0x2, (%rdi)           # write 2 to status_register
    movl (%rdi), %eax           # first volatile read
    movl (%rdi), %edx           # second volatile read
    addl %edx, %eax
    ret
