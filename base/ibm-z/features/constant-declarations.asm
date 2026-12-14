.equ MAX_RETRIES, 3
.section .text
.globl totalAttempts
totalAttempts:
    aghi %r2, MAX_RETRIES  # Returns extra + 3 (5 for extra = 2)
    br %r14
