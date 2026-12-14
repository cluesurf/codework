; Advance pointer X by 2 bytes into values and compute pointer difference
.data
values:
    .byte 10, 20, 30, 40

.text
.global read_offset
read_offset:
    ldi r26, lo8(values)
    ldi r27, hi8(values)
    movw r30, r26
    adiw r26, 2         ; ptr + 2
    ld  r24, X          ; *(ptr + 2) == 30
    adiw r26, 1         ; ptr + 3
    sub r26, r30        ; (ptr + 3) - ptr == 3
    mov r22, r26
    ret
