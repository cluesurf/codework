/* ABL provides 32-bit INTEGER, 64-bit INT64, and exact-width MEMPTR integer layout */
DEFINE VARIABLE counter AS INT64   INITIAL 1000000000000 NO-UNDO.
DEFINE VARIABLE buf     AS MEMPTR  NO-UNDO.
DEFINE VARIABLE small   AS INTEGER NO-UNDO.
DEFINE VARIABLE port    AS INTEGER NO-UNDO.

SET-SIZE(buf) = 11.
PUT-BYTE(buf, 1)           = 127.     /* 1 byte  (Int8 max)   */
PUT-UNSIGNED-SHORT(buf, 2) = 65535.   /* 2 bytes (UInt16 max) */
PUT-INT64(buf, 4)          = counter. /* 8 bytes (Int64)      */

small = GET-BYTE(buf, 1).
port  = GET-UNSIGNED-SHORT(buf, 2).
PUT UNFORMATTED STRING(small) " (1B) " STRING(port) " (2B) "
                STRING(GET-INT64(buf, 4)) " (8B)" SKIP.
SET-SIZE(buf) = 0.
