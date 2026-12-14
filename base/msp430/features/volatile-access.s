; Emit every MMIO store and load verbatim without coalescing
.equ STATUS_REG, 0x0140

.section .text
.global touch_status
touch_status:
    mov.w #0x0001, &STATUS_REG ; first volatile write
    mov.w #0x0002, &STATUS_REG ; second volatile write
    mov.w &STATUS_REG, r12     ; first volatile read
    mov.w &STATUS_REG, r13     ; second volatile read
    ret
