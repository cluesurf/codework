.globl addRegisters
addRegisters:
    agr %r2, %r3         # %r2 = %r2 + %r3 using explicit s390x registers
    br %r14
