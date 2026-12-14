; Allocate 4 bytes, sum [5, 10, 15, 20] = 50, free block, null pointer
ptr = $20
        .import alloc_block, free_block
init_vals: .byte 5, 10, 15, 20
sum_and_free:
        lda #$04
        jsr alloc_block ; returns block address in ptr/ptr+1
        ldy #$03
        lda #$00
fill_sum:
        pha
        lda init_vals,y
        sta (ptr),y
        pla
        clc
        adc (ptr),y     ; accumulate sum -> 50
        dey
        bpl fill_sum
        pha
        jsr free_block  ; release exact heap block
        lda #$00
        sta ptr         ; null out pointer
        sta ptr+1
        pla
        rts
