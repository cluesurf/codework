GET "libhdr"

LET start() = VALOF {
    LET area = VALOF {
        LET width = 6
        LET height = 7
        RESULTIS width * height
    }
    writef("%n*n", area)
    RESULTIS 0
}
