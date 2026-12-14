GET "libhdr"

LET start() = VALOF {
    LET binVal = #B101010
    LET octVal = #O52
    LET hexVal = #X2A
    writef("%n %n %n*n", binVal, octVal, hexVal)
    RESULTIS 0
}
