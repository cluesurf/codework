SUB MultiplyMatrices (n AS LONG, a() AS DOUBLE, b() AS DOUBLE, traceVal AS DOUBLE, sumVal AS DOUBLE, c00 AS DOUBLE, cmid AS DOUBLE, cnn AS DOUBLE)
    DIM total AS LONG
    DIM i AS LONG
    DIM j AS LONG
    DIM k AS LONG
    DIM rowI AS LONG
    DIM rowK AS LONG
    DIM midIdx AS LONG
    DIM aik AS DOUBLE

    total = n * n
    REDIM c(0 TO total - 1) AS DOUBLE

    FOR i = 0 TO n - 1
        rowI = i * n
        FOR k = 0 TO n - 1
            aik = a(rowI + k)
            rowK = k * n
            FOR j = 0 TO n - 1
                c(rowI + j) = c(rowI + j) + aik * b(rowK + j)
            NEXT j
        NEXT k
    NEXT i

    traceVal = 0#
    sumVal = 0#
    FOR i = 0 TO n - 1
        traceVal = traceVal + c(i * n + i)
        rowI = i * n
        FOR j = 0 TO n - 1
            sumVal = sumVal + c(rowI + j)
        NEXT j
    NEXT i

    midIdx = n \ 2
    c00 = c(0)
    cmid = c(midIdx * n + midIdx)
    cnn = c(total - 1)
END SUB

FUNCTION FormatFixed6$ (val AS DOUBLE)
    DIM neg AS STRING
    DIM av AS DOUBLE
    DIM wp AS _INTEGER64
    DIM fp AS LONG
    DIM fs AS STRING

    neg = ""
    av = val
    IF av < 0# THEN
        neg = "-"
        av = -av
    END IF
    av = av + 0.0000005#
    wp = INT(av)
    fp = INT((av - wp) * 1000000#)
    fs = LTRIM$(STR$(fp))
    DO WHILE LEN(fs) < 6
        fs = "0" + fs
    LOOP
    FormatFixed6$ = neg + LTRIM$(STR$(wp)) + "." + fs
END FUNCTION
