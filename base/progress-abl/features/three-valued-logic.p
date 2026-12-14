/* LOGICAL expressions propagate the Unknown value (?) distinctly from TRUE and FALSE */
DEFINE VARIABLE unkAndFalse AS LOGICAL NO-UNDO.
DEFINE VARIABLE unkOrTrue   AS LOGICAL NO-UNDO.
DEFINE VARIABLE unkAndTrue  AS LOGICAL NO-UNDO.

unkAndFalse = (? AND FALSE). /* FALSE */
unkOrTrue   = (? OR TRUE).   /* TRUE  */
unkAndTrue  = (? AND TRUE).  /* ? (UNKNOWN) */

DEFINE TEMP-TABLE ttBonus NO-UNDO FIELD name AS CHARACTER FIELD bonus AS INTEGER.
CREATE ttBonus. ASSIGN ttBonus.name = "Ada" ttBonus.bonus = 10.
CREATE ttBonus. ASSIGN ttBonus.name = "Ben" ttBonus.bonus = ?.

PUT UNFORMATTED STRING(unkAndFalse) " " STRING(unkOrTrue) " " STRING(unkAndTrue) SKIP.
FOR EACH ttBonus NO-LOCK WHERE ttBonus.bonus <> ? AND ttBonus.bonus <> 10:
    PUT UNFORMATTED ttBonus.name SKIP. /* yields zero rows */
END.
