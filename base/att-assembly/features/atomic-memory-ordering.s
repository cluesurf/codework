.section .bss
payload: .quad 0
ready:   .long 0

.section .text
.globl publish_payload
publish_payload:
    movq $42, payload(%rip)
    movl $1, %eax
    xchgl %eax, ready(%rip)     # release store (implicit LOCK on x86-64)
    ret

.globl consume_payload
consume_payload:
.Lspin:
    movl ready(%rip), %eax      # acquire load on x86-64 TSO
    testl %eax, %eax
    jnz .Lready
    pause
    jmp .Lspin
.Lready:
    movq payload(%rip), %rax
    ret
