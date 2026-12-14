format ELF64
public total_attempts

MAX_RETRIES = 3

section '.text' executable
; rdi = extra -> returns MAX_RETRIES + extra (5 when extra = 2)
total_attempts:
    lea rax, [rdi + MAX_RETRIES]
    ret
