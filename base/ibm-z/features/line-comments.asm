# Returns twice the 64-bit integer argument in %r2
.globl doubleValue
doubleValue:
    sllg %r2, %r2, 1     # Multiply %r2 by 2 via left shift
    br %r14              # Return 2 * n to caller
