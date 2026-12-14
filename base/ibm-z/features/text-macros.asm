.macro MAX_VALUE dst, a, b
    lghi \dst, (\a)
    lghi %r0, (\b)
    cgr %r0, \dst
    locgrh \dst, %r0
.endm
.section .text
.globl testMaxMacro
testMaxMacro:
    MAX_VALUE %r2, 10, 25      # 25
    MAX_VALUE %r3, 3 + 4, 6    # 7
    br %r14
