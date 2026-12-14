GET "libhdr"

LET first_even(nums, len) = VALOF {
    FOR i = 0 TO len - 1 DO
        IF (nums!i & 1) = 0 DO RESULTIS nums!i
    RESULTIS -1
}

LET start() = VALOF {
    LET nums = TABLE 3, 7, 8, 10
    writef("%n*n", first_even(nums, 4))
    RESULTIS 0
}
