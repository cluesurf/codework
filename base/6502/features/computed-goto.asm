; Dispatch opcode (1..3) through a 3-entry jump table
PTR = $00
dispatch:
        sec
        sbc #$01        ; 0-based index (0, 1, 2)
        asl a           ; multiply by 2 for 16-bit addresses
        tax
        lda jump_table,x
        sta PTR
        lda jump_table+1,x
        sta PTR+1
        jmp (PTR)       ; indirect computed jump
jump_table:
        .word l1, l2, l3
l1:     lda #<str_add
        rts
l2:     lda #<str_sub
        rts
l3:     lda #<str_mul
        rts
str_add: .byte "add", $00
str_sub: .byte "sub", $00
str_mul: .byte "mul", $00
