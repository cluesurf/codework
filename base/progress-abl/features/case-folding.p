/* Progress ABL folds identifier casing across all declarations and references */
FUNCTION runCounter RETURNS INTEGER ():
    DEFINE VARIABLE TotalCount AS INTEGER INITIAL 0 NO-UNDO.

    totalcount = totalcount + 1.
    totalcount = totalcount + 1.
    RETURN TOTALCOUNT.
END FUNCTION.

PUT UNFORMATTED STRING(runCounter()) SKIP. /* 2 */
