.section .text
.globl add_integers
.type add_integers, @function
# System V AMD64 C ABI: args in %edi, %esi; result in %eax
add_integers:
    movl %edi, %eax
    addl %esi, %eax
    ret

.globl pass_to_consumer
pass_to_consumer:
    leaq add_integers(%rip), %rax
    movl $19, %edi
    movl $23, %esi
    jmp *%rax
