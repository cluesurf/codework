GET "libhdr"

LET count_digits(n) = VALOF {
    LET digits = 0
    {
        digits := digits + 1
        n := n / 10
    } REPEATUNTIL n = 0
    RESULTIS digits
}

LET start() = VALOF {
    writef("%n %n*n", count_digits(0), count_digits(420))
    RESULTIS 0
}
