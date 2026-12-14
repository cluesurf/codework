; Checked 8-bit unsigned addition trapping overflow via carry flag (BCS)
OTHER = $00
checked_add_u8:
        clc
        adc OTHER
        bcs overflow    ; carry set if sum > 255
        ldx #$00        ; X = 0 (ok), A = sum
        rts
overflow:
        ldx #$01        ; X = 1 (overflow error)
        rts
