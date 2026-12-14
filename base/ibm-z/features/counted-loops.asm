.globl sumSquares
sumSquares:
    lghi %r2, 0          # accumulator = 0
    lghi %r3, 1          # i = 1
.Lloop:
    lgr %r4, %r3
    msgr %r4, %r3        # i * i
    agr %r2, %r4         # accumulator += i * i
    aghi %r3, 1
    cgijle %r3, 5, .Lloop
    br %r14              # Returns 55
