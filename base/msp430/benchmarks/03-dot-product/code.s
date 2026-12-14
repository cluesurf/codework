.section .text
.globl dot_product
.type dot_product, @function
dot_product:
    push.w r9
    push.w r8

    clr.w r15
    tst.w r14
    jz .Ldone

.Ldot_loop:
    mov.w @r12+, r8
    mov.w @r13+, r9
    tst.w r8
    jz .Lmul_done
.Lmul_loop:
    bit.w #1, r8
    jz .Lskip_add
    add.w r9, r15
.Lskip_add:
    rla.w r9
    clrc
    rrc.w r8
    jnz .Lmul_loop
.Lmul_done:
    dec.w r14
    jnz .Ldot_loop

.Ldone:
    mov.w r15, r12
    pop.w r8
    pop.w r9
    ret
.size dot_product, .-dot_product
