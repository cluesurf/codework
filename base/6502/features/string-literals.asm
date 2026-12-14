; Null-terminated string containing escaped quotes and trailing LF
greeting:
        .byte "Hello, ", $22, "world", $22, $0A, $00
check_lf:
        ldx #$00
find_end:
        lda greeting,x
        beq at_end
        inx
        bne find_end
at_end:
        dex
        lda greeting,x  ; A = $0A (line feed)
        rts
