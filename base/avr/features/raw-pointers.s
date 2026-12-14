; Mutate count directly through raw 16-bit SRAM address in X
.data
count:
    .byte 10

.text
.global write_via_ptr
write_via_ptr:
    ldi r26, lo8(count)
    ldi r27, hi8(count)
    ldi r16, 25
    st  X, r16          ; *ptr = 25
    ld  r24, X          ; read back 25
    ret
