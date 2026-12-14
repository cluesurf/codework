; Compile-time constant MAX_RETRIES = 3
.equ MAX_RETRIES, 3

.section .text
.global total_attempts
total_attempts:
    add.w #MAX_RETRIES, r12    ; total_attempts(2) -> 5
    ret
