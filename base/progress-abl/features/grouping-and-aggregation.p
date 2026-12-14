/* BREAK BY with ACCUMULATE computes per-group counts and sums with HAVING-style filtering */
DEFINE TEMP-TABLE ttSalary NO-UNDO
    FIELD department AS CHARACTER
    FIELD amount     AS INTEGER.

CREATE ttSalary. ASSIGN ttSalary.department = "Eng" ttSalary.amount = 100.
CREATE ttSalary. ASSIGN ttSalary.department = "Eng" ttSalary.amount = 140.
CREATE ttSalary. ASSIGN ttSalary.department = "Ops" ttSalary.amount = 90.
CREATE ttSalary. ASSIGN ttSalary.department = "Ops" ttSalary.amount = 110.

FOR EACH ttSalary NO-LOCK BREAK BY ttSalary.department:
    ACCUMULATE ttSalary.amount (COUNT TOTAL BY ttSalary.department).
    IF LAST-OF(ttSalary.department) THEN DO:
        IF (ACCUM TOTAL BY ttSalary.department ttSalary.amount) > 200 THEN
            PUT UNFORMATTED
                ttSalary.department
                " count=" STRING(ACCUM COUNT BY ttSalary.department ttSalary.amount)
                " total=" STRING(ACCUM TOTAL BY ttSalary.department ttSalary.amount) SKIP.
    END.
END.
