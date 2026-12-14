.section .bss
output_buffer:
    .skip 16

.section .text
.globl main
.type main, @function
main:
    call #hello_message
    cmp.w #14, r13
    jne .Lfail

    mov.w #output_buffer, r14
    mov.w r13, r15
.Lcopy_loop:
    mov.b @r12+, 0(r14)
    inc.w r14
    dec.w r15
    jnz .Lcopy_loop

    cmp.b #'H', &output_buffer
    jne .Lfail
    cmp.b #10, &output_buffer+13
    jne .Lfail

    clr.w r12
    ret

.Lfail:
    mov.w #1, r12
    ret
.size main, .-main
