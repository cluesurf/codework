.syntax unified
.equ MAX_RETRIES, 3
.global total_attempts
total_attempts:
    add r0, r0, #MAX_RETRIES
    bx lr
