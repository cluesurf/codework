; MSP430 C EABI: 32-bit left in R12:R13, right in R14:R15, return in R12:R13
.section .text
.global add_integers
.type add_integers, @function
add_integers:
    add.w r14, r12             ; add low 16 bits
    addc.w r15, r13            ; add high 16 bits with carry
    ret                        ; add_integers(19, 23) -> 42
