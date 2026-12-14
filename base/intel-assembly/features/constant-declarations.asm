; Compile-time constant via equ
MAX_RETRIES equ 3

totalAttempts:
    lea rax, [rdi + MAX_RETRIES]    ; totalAttempts(2) => 5
    ret
