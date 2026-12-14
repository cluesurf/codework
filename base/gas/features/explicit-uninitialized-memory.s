.text
.globl scratch_sum
scratch_sum:
    sub $16, %rsp
    movb $1, 0(%rsp)
    movb $2, 1(%rsp)
    movb $3, 2(%rsp)
    movb $4, 3(%rsp)
    movzbl 0(%rsp), %eax
    movzbl 1(%rsp), %ecx
    add %ecx, %eax
    movzbl 2(%rsp), %ecx
    add %ecx, %eax
    movzbl 3(%rsp), %ecx
    add %ecx, %eax
    add $16, %rsp
    ret
