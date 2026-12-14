.bss
.balign 8
payload: .skip 8
ready:   .skip 4

.text
.globl publish_payload
publish_payload:
    movq $42, payload(%rip)
    movl $1, %eax
    xchgl %eax, ready(%rip)
    ret

.globl consume_payload
consume_payload:
.Lspin:
    movl ready(%rip), %eax
    test %eax, %eax
    jz .Lspin
    lfence
    movq payload(%rip), %rax
    ret
