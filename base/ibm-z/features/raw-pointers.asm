.globl writeThroughPtr
writeThroughPtr:
    aghi %r15, -168
    lghi %r0, 10
    stg %r0, 160(%r15)   # Local integer count = 10
    la %r1, 160(%r15)    # Raw mutable pointer ptr = &count
    lghi %r0, 25
    stg %r0, 0(%r1)      # *ptr = 25
    lg %r2, 160(%r15)    # Read back count -> 25
    aghi %r15, 168
    br %r14
