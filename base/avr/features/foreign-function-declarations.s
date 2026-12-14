; Declare external libc abs(int16_t) and invoke it on -42 and 17
.extern abs
.text
.global test_abs
test_abs:
    ldi r24, lo8(-42)
    ldi r25, hi8(-42)
    call abs            ; r25:r24 = 42
    movw r18, r24
    ldi r24, 17
    clr r25
    call abs            ; r25:r24 = 17
    ret
