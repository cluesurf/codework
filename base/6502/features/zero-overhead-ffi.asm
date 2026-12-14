; Direct machine JSR call into external C math symbol _hypot
        .import _hypot
ARG_X = $10
ARG_Y = $14
call_hypot:
        lda #$03
        sta ARG_X
        lda #$04
        sta ARG_Y
        jsr _hypot      ; direct call, zero wrapper allocation
        rts
