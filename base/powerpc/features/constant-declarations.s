# Compile-time constant MAX_RETRIES = 3
.equ MAX_RETRIES, 3

.section .text
.globl total_attempts
total_attempts:
    addi 3, 3, MAX_RETRIES
    blr
