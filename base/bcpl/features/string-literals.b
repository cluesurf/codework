GET "libhdr"

LET start() = VALOF {
    LET greeting = "Hello, *"world*"*n"
    writes(greeting)
    writef("len=%n*n", greeting%0)
    RESULTIS 0
}
