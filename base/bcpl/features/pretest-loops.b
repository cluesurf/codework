GET "libhdr"

LET halvings(n) = VALOF {
    LET steps = 0
    WHILE n > 1 DO {
        n := n / 2
        steps := steps + 1
    }
    RESULTIS steps
}

LET start() = VALOF {
    writef("%n %n*n", halvings(1), halvings(16))
    RESULTIS 0
}
