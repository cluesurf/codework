/* Mutable variables update in place with standard = assignment */
FUNCTION computeScore RETURNS INTEGER ():
    DEFINE VARIABLE score AS INTEGER INITIAL 10 NO-UNDO.

    score = score + 15.
    score = 40.
    RETURN score.
END FUNCTION.

PUT UNFORMATTED STRING(computeScore()) SKIP. /* 40 */
