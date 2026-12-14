GET "libhdr"

LET record_sign(n, log, idx) BE {
    TEST n > 0 THEN
        log!(!idx) := "pos"
    ELSE TEST n = 0 THEN
        log!(!idx) := "zero"
    ELSE
        log!(!idx) := "neg"
    !idx := !idx + 1
}
