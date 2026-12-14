; .noinit skips startup zero-fill; initialize all 4 bytes before summing
.section .noinit
scratch:
    .space 4

.text
.global fill_and_sum
fill_and_sum:
    ldi r30, lo8(scratch)
    ldi r31, hi8(scratch)
    ldi r16, 1
    st  Z+, r16
    ldi r16, 2
    st  Z+, r16
    ldi r16, 3
    st  Z+, r16
    ldi r16, 4
    st  Z,  r16
    ldi r24, 10
    ret
