GET "libhdr"

MANIFEST {
    MAX_RETRIES = 3
}

LET totalAttempts(extra) = MAX_RETRIES + extra

LET start() = VALOF {
    writef("%n*n", totalAttempts(2))
    RESULTIS 0
}
