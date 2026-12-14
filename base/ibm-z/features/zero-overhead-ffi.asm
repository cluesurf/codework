.extern hypot
.section .rodata
v_three: .double 3.0
v_four:  .double 4.0
.section .text
.globl directHypot
directHypot:
    larl %r1, v_three
    ld %f0, 0(%r1)
    larl %r1, v_four
    ld %f2, 0(%r1)
    jg hypot@PLT         # Direct tail-call into C hypot(3.0, 4.0) -> 5.0
