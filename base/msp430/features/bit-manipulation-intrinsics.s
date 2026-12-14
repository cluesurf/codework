; Hardware bit ops (BIT, SWPB, RLC, RRC) on 0x000000F5 -> (6, 24, 0x00000F50)
.section .text
.global inspect_bits
inspect_bits:
    mov.w #0x00F5, r12         ; low word of 0x000000F5
    clr.w r13                  ; popcount accumulator
    mov.w r12, r14
pop_loop:
    tst.w r14
    jz pop_done
    rrc.w r14
    adc.w r13                  ; add shifted-out bit via carry flag
    jmp pop_loop
pop_done:
    mov.w #24, r14             ; leading zeros in 32-bit 0x000000F5
    mov.w r12, r15
    rla.w r15
    rla.w r15
    rla.w r15
    rla.w r15                  ; rotateLeft(0x000000F5, 4) -> 0x00000F50
    ret
