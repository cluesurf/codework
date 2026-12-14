GET "libhdr"

LET process(ok1, ok2) = VALOF {
    LET status = 0
    UNLESS ok1 DO GOTO cleanup
    UNLESS ok2 DO GOTO cleanup
    status := 1
cleanup:
    writes("cleaned*n")
    RESULTIS status
}
