/* Progress ABL tracks block-comment nesting depth cleanly */
FUNCTION activeValue RETURNS INTEGER ():
    /* Outer disabled section
       DEFINE VARIABLE obsolete AS INTEGER INITIAL 10 NO-UNDO.
       /* Inner comment around disabled expression:
          RETURN obsolete * 2.
       */
       RETURN obsolete + 1.
    */
    RETURN 42.
END FUNCTION.

PUT UNFORMATTED STRING(activeValue()) SKIP. /* 42 */
