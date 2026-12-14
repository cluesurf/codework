    PUBLIC prime_sieve

    SECTION bss_user
sieve_limit:
    DEFS 1
sieve_prime:
    DEFS 1

    SECTION code_user
prime_sieve:
    CP 2
    JR NC, .start
    LD HL, 0
    RET

.start:
    LD (sieve_limit), A
    PUSH HL
    POP IX

    LD (HL), 0
    INC HL
    LD (HL), 0
    INC HL
    LD (HL), 1

    SUB 2
    JR Z, .fill_done
    LD C, A
    LD B, 0
    LD D, H
    LD E, L
    INC DE
    LDIR
.fill_done:

    LD A, 2
    LD (sieve_prime), A
.outer_loop:
    LD A, (sieve_prime)
    LD B, A
    LD D, 0
    LD E, A
    LD HL, 0
.square_loop:
    ADD HL, DE
    DJNZ .square_loop

    LD A, H
    OR A
    JR NZ, .count_init
    LD A, (sieve_limit)
    CP L
    JR C, .count_init

    LD D, L
    PUSH IX
    POP HL
    LD A, (sieve_prime)
    LD C, A
    LD B, 0
    ADD HL, BC
    LD A, (HL)
    OR A
    JR Z, .next_prime

.mark_loop:
    PUSH IX
    POP HL
    LD B, 0
    LD C, D
    ADD HL, BC
    LD (HL), 0

    LD A, (sieve_prime)
    ADD A, D
    JR C, .next_prime
    LD D, A
    LD A, (sieve_limit)
    CP D
    JR NC, .mark_loop

.next_prime:
    LD A, (sieve_prime)
    INC A
    LD (sieve_prime), A
    JR .outer_loop

.count_init:
    PUSH IX
    POP HL
    INC HL
    INC HL
    LD A, (sieve_limit)
    SUB 1
    LD B, A
    LD C, 0
.count_loop:
    LD A, (HL)
    ADD A, C
    LD C, A
    INC HL
    DJNZ .count_loop

    LD H, 0
    LD L, C
    RET
