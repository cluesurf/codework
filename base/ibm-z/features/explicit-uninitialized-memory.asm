.globl sumScratchBytes
sumScratchBytes:
    aghi %r15, -168      # Reserve 8 uninitialized stack bytes (no zeroing)
    mvi 160(%r15), 1
    mvi 161(%r15), 2
    mvi 162(%r15), 3
    mvi 163(%r15), 4
    llgc %r2, 160(%r15)
    llgc %r3, 161(%r15)
    agr %r2, %r3
    llgc %r3, 162(%r15)
    agr %r2, %r3
    llgc %r3, 163(%r15)
    agr %r2, %r3         # Sum = 10
    aghi %r15, 168
    br %r14
