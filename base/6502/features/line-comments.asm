; Double the 8-bit integer passed in accumulator A
double_value:
        asl a           ; shift left 1 bit to multiply by 2
        rts             ; return 2 * n in A
