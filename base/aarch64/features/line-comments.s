.text
.global double_value
// Multiply the 64-bit integer argument in x0 by two
double_value:
    lsl x0, x0, #1    // shift left by 1 bit to compute 2 * n
    ret
