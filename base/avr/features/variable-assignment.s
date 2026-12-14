; Mutable SRAM variable score updated across assignments
.data
score:
    .byte 10

.text
.global update_score
update_score:
    lds r24, score
    subi r24, -15       ; score = score + 15 (25)
    sts score, r24
    ldi r24, 40         ; score = 40
    sts score, r24
    lds r24, score      ; returns 40
    ret
