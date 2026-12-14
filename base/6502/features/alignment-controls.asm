; Align 64-bit counter on a 64-byte cache-line boundary
        .segment "BSS"
        .align 64
cache_line_counter:
        .res 8
        .segment "CODE"
check_alignment:
        lda #<cache_line_counter
        and #$3F        ; address modulo 64 == 0
        rts
