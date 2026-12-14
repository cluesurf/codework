    PUBLIC dot_product

    SECTION code_user
dot_product:
    LD HL, 0
    LD A, B
    OR A
    RET Z

.dot_loop:
    PUSH BC
    LD A, (IX + 0)
    LD E, (IY + 0)
    LD D, 0
    LD B, 8
.multiply_loop:
    SRL A
    JR NC, .skip_add
    ADD HL, DE
.skip_add:
    SLA E
    RL D
    DJNZ .multiply_loop

    INC IX
    INC IY
    POP BC
    DJNZ .dot_loop
    RET
