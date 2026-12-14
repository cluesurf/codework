.set noreorder
.equ MAX_RETRIES, 3

.section .text
.globl total_attempts
total_attempts:
    jr $ra
    addiu $v0, $a0, MAX_RETRIES
