/* MEMPTR allocates explicit heap buffers freed deterministically with SET-SIZE = 0 */
DEFINE VARIABLE heapBuf AS MEMPTR  NO-UNDO.
DEFINE VARIABLE idx     AS INTEGER NO-UNDO.
DEFINE VARIABLE total   AS INTEGER INITIAL 0 NO-UNDO.

SET-SIZE(heapBuf) = 16.
PUT-LONG(heapBuf, 1)  = 5.
PUT-LONG(heapBuf, 5)  = 10.
PUT-LONG(heapBuf, 9)  = 15.
PUT-LONG(heapBuf, 13) = 20.

DO idx = 1 TO 4:
    total = total + GET-LONG(heapBuf, (idx - 1) * 4 + 1).
END.

SET-SIZE(heapBuf) = 0. /* Releases heap memory and resets MEMPTR to null */
PUT UNFORMATTED "sum=" STRING(total) " bytes=" STRING(GET-SIZE(heapBuf)) SKIP. /* 50, 0 */
