GET "libhdr"

LET start() = VALOF {
    LET arr = getvec(3)
    LET sum = 0
    arr!0 := 5; arr!1 := 10; arr!2 := 15; arr!3 := 20
    FOR i = 0 TO 3 DO sum := sum + arr!i
    freevec(arr)
    arr := 0
    writef("%n*n", sum)
    RESULTIS 0
}
