; Left shift, arithmetic right shift, and 32-bit logical right shift
.section .text
.global shift_demo
shift_demo:
    mov.w #3, r12
    rla.w r12
    rla.w r12                  ; 3 << 2 = 12
    mov.w #-16, r13
    rra.w r13
    rra.w r13                  ; -16 >> 2 = -4 (arithmetic)
    mov.w #0xFFF0, r14         ; low 16 bits of 32-bit -16
    mov.w #0xFFFF, r15         ; high 16 bits of 32-bit -16
    clrc
    rrc.w r15
    rrc.w r14
    clrc
    rrc.w r15
    rrc.w r14                  ; 0x3FFFFFFC = 1073741820
    ret
