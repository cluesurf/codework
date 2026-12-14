; Bare-metal MSP430 module with zero libc or OS runtime linkage
.section .text
.global add_mmio
add_mmio:
    add.w r14, r12             ; 32-bit a + b low word
    addc.w r15, r13            ; 32-bit a + b high word
    ret

.global _reset_vector
_reset_vector:
    mov.w #0x5A80, &0x0120     ; halt watchdog for freestanding firmware
    mov.w #0x0400, sp          ; initialize RAM stack pointer
    jmp _reset_vector
