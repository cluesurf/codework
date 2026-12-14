.globl checkRadix
checkRadix:
    lghi %r2, 0b101010   # Binary 42
    lghi %r3, 052        # Octal 42
    lghi %r4, 0x2A       # Hexadecimal 42
    lghi %r0, 0
    cgr %r2, %r3
    jne .Ldone
    cgr %r2, %r4
    jne .Ldone
    lghi %r0, 1
.Ldone:
    lgr %r2, %r0
    br %r14
