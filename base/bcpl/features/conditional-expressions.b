GET "libhdr"

LET start() = VALOF {
    LET temp = 22
    LET tier = temp >= 30 -> "hot",
               temp >= 15 -> "mild", "cold"
    writef("%s*n", tier)
    RESULTIS 0
}
