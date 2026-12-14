GET "libhdr"

LET start() = VALOF {
    LET isReady  = TRUE
    LET hasError = FALSE
    LET ok   = isReady & ~hasError
    LET fail = ~isReady | hasError
    writef("%n %n*n", ok, fail)
    RESULTIS 0
}
