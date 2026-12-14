GET "libhdr"

LET start() = VALOF {
    LET values = TABLE 10, 20, 30, 40
    LET ptr = values
    LET third = !(ptr + 2)
    LET diff = (ptr + 3) - ptr
    writef("%n %n*n", third, diff)
    RESULTIS 0
}
