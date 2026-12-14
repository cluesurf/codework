/* BREAK BY automatically exposes FIRST-OF and LAST-OF group boundary flags */
DEFINE TEMP-TABLE ttEntry NO-UNDO
    FIELD department AS CHARACTER
    FIELD amount     AS INTEGER
    INDEX idxDept department.

DEFINE VARIABLE deptTotal AS INTEGER NO-UNDO.

CREATE ttEntry. ASSIGN ttEntry.department = "Eng" ttEntry.amount = 10.
CREATE ttEntry. ASSIGN ttEntry.department = "Eng" ttEntry.amount = 25.
CREATE ttEntry. ASSIGN ttEntry.department = "Ops" ttEntry.amount = 15.
CREATE ttEntry. ASSIGN ttEntry.department = "Ops" ttEntry.amount = 5.

FOR EACH ttEntry NO-LOCK BREAK BY ttEntry.department:
    IF FIRST-OF(ttEntry.department) THEN deptTotal = 0.
    deptTotal = deptTotal + ttEntry.amount.
    IF LAST-OF(ttEntry.department) THEN
        PUT UNFORMATTED ttEntry.department ":" STRING(deptTotal) SKIP. /* Eng:35, Ops:20 */
END.
