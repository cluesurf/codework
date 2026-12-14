.section .text
.globl addIntegers
.type addIntegers, @function
addIntegers:
    # s390x C ELF ABI: Int32 args in %r2, %r3; return Int32 in %r2
    ar %r2, %r3
    lgfr %r2, %r2
    br %r14
.globl callViaCAbi
callViaCAbi:
    larl %r1, addIntegers
    lghi %r2, 19
    lghi %r3, 23
    br %r1
