; Direct register-to-register addition using MSP430 ABI registers
.section .text
.global add_registers
add_registers:
    add.w r13, r12             ; R12 = R12 + R13
    ret
