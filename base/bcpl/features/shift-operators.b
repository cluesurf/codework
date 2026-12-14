GET "libhdr"

LET start() = VALOF {
    LET leftShift  = 3 << 2
    LET arithRight = (-16) / 4
    LET logicRight = (-16) >> 2
    writef("%n %n %n*n", leftShift, arithRight, logicRight)
    RESULTIS 0
}
