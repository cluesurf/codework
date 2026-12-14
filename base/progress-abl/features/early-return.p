/* RETURN exits a function immediately upon finding the first matching value */
FUNCTION firstEven RETURNS INTEGER (INPUT nums AS INTEGER EXTENT 4):
    DEFINE VARIABLE idx AS INTEGER NO-UNDO.

    DO idx = 1 TO 4:
        IF (nums[idx] MODULO 2) = 0 THEN
            RETURN nums[idx].
    END.
    RETURN -1.
END FUNCTION.

DEFINE VARIABLE listA AS INTEGER EXTENT 4 INITIAL [1, 3, 8, 10] NO-UNDO.
DEFINE VARIABLE listB AS INTEGER EXTENT 4 INITIAL [1, 3, 5, 7]  NO-UNDO.
PUT UNFORMATTED STRING(firstEven(listA)) " " STRING(firstEven(listB)) SKIP. /* 8 -1 */
