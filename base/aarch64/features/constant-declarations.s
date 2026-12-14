.equ MAX_RETRIES, 3
.text
.global total_attempts
// total_attempts(x0 = extra) -> MAX_RETRIES + extra (5 for extra=2)
total_attempts:
    add x0, x0, #MAX_RETRIES
    ret
