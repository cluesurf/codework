.section .text
.globl prime_sieve
.type prime_sieve, @function
prime_sieve:
    pushl %ebx
    pushl %esi
    pushl %edi

    movl 16(%esp), %esi
    movl 20(%esp), %edi
    cmpl $2, %edi
    jb .Lreturn_zero

    movb $0, (%esi)
    movb $0, 1(%esi)
    movl $2, %edx
.Lfill_loop:
    movb $1, (%esi,%edx,1)
    incl %edx
    cmpl %edi, %edx
    jbe .Lfill_loop

    movl $2, %ecx
.Louter_loop:
    movl %ecx, %eax
    imull %ecx, %eax
    cmpl %edi, %eax
    ja .Lcount_init
    cmpb $0, (%esi,%ecx,1)
    je .Lnext_prime
.Lmark_loop:
    movb $0, (%esi,%eax,1)
    addl %ecx, %eax
    cmpl %edi, %eax
    jbe .Lmark_loop
.Lnext_prime:
    incl %ecx
    jmp .Louter_loop

.Lcount_init:
    xorl %eax, %eax
    movl $2, %edx
.Lcount_loop:
    movzbl (%esi,%edx,1), %ebx
    addl %ebx, %eax
    incl %edx
    cmpl %edi, %edx
    jbe .Lcount_loop
    jmp .Ldone

.Lreturn_zero:
    xorl %eax, %eax
.Ldone:
    popl %edi
    popl %esi
    popl %ebx
    ret
.size prime_sieve, .-prime_sieve
