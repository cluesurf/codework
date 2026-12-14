! Compile-time constant MAX_RETRIES = 3
.equ MAX_RETRIES, 3

.section ".text"
.global total_attempts
total_attempts:
    retl
    add %o0, MAX_RETRIES, %o0
