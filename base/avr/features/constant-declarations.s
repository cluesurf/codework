; Compile-time constant MAX_RETRIES = 3
.equ MAX_RETRIES, 3
.text
.global totalAttempts
totalAttempts:
    ldi r25, MAX_RETRIES
    add r24, r25        ; totalAttempts(2) -> 5 in r24
    ret
