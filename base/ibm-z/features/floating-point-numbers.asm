.section .rodata
pi_val:   .double 3.141592653589793
one_val:  .double 1.0
zero_val: .double 0.0
.section .text
.globl circleArea
circleArea:
    larl %r1, pi_val
    ld %f2, 0(%r1)
    mdbr %f0, %f0        # radius * radius
    mdbr %f0, %f2        # pi * radius^2
    br %r14
.globl checkSpecials
checkSpecials:
    larl %r1, one_val
    ld %f0, 0(%r1)
    larl %r1, zero_val
    ld %f2, 0(%r1)
    ddbr %f0, %f2        # 1.0 / 0.0 = +Infinity
    ldr %f4, %f2
    ddbr %f4, %f2        # 0.0 / 0.0 = NaN
    cdbr %f4, %f4        # Sets CC=3 (unordered, NaN != NaN)
    br %r14
