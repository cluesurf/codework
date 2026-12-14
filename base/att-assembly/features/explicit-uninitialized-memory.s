.section .text
.globl fill_scratch_sum
fill_scratch_sum:
    subq $16, %rsp              # uninitialized stack buffer (no zero-fill)
    movb $1, (%rsp)
    movb $2, 1(%rsp)
    movb $3, 2(%rsp)
    movb $4, 3(%rsp)
    movzbl (%rsp), %eax
    movzbl 1(%rsp), %ecx
    addl %ecx, %eax
    movzbl 2(%rsp), %ecx
    addl %ecx, %eax
    movzbl 3(%rsp), %ecx
    addl %ecx, %eax             # sum = 10
    addq $16, %rsp
    ret
