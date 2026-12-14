.section .data
payload: .quad 0
ready:   .quad 0
.section .text
.globl producer
producer:
    larl %r1, payload
    mvghi 0(%r1), 42
    bcr 14, 0            # Release barrier
    larl %r1, ready
    mvghi 0(%r1), 1
    br %r14
.globl consumer
consumer:
    larl %r1, ready
.Lspin:
    lg %r0, 0(%r1)
    ltgr %r0, %r0
    jz .Lspin
    bcr 14, 0            # Acquire barrier
    larl %r1, payload
    lg %r2, 0(%r1)       # Guaranteed to observe 42
    br %r14
