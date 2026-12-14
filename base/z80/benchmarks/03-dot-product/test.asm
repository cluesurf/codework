    EXTERN dot_product

    SECTION rodata_user
vector_a:
    DEFB 1, 2, 3, 4, 5, 6, 7, 8
vector_b:
    DEFB 10, 20, 30, 40, 50, 60, 70, 80

    SECTION code_user
_start:
    LD SP, $FFFE
    LD IX, vector_a
    LD IY, vector_b
    LD B, 8
    CALL dot_product

    LD A, L
    CP $F8
    JR NZ, .fail
    LD A, H
    CP $07
    JR NZ, .fail

    LD HL, 0
    HALT

.fail:
    LD HL, 1
    HALT
