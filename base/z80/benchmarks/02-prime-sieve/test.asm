    EXTERN prime_sieve

    SECTION code_user
_start:
    LD SP, $FFFE
    LD HL, sieve_flags
    LD A, 200
    CALL prime_sieve

    LD A, H
    OR A
    JR NZ, .fail
    LD A, L
    CP 46
    JR NZ, .fail

    LD HL, 0
    HALT

.fail:
    LD HL, 1
    HALT

    SECTION bss_user
sieve_flags:
    DEFS 201
