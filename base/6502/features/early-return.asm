; Return first even byte in nums, or $FF (-1) if none
first_even:
        ldx #$00
scan_loop:
        cpx nums_len
        beq not_found
        lda nums,x
        and #$01
        beq found_even  ; exit immediately on first even value
        inx
        bne scan_loop
not_found:
        lda #$FF        ; -1
        rts
found_even:
        lda nums,x
        rts
nums_len: .byte 4
nums:     .byte 3, 7, 8, 12
