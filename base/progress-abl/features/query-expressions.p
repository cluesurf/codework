/* Integrated ABL queries filter, sort, and project records natively */
DEFINE TEMP-TABLE ttEmployee NO-UNDO
    FIELD name       AS CHARACTER
    FIELD department AS CHARACTER
    FIELD salary     AS INTEGER.
DEFINE QUERY qEmp FOR ttEmployee.

CREATE ttEmployee. ASSIGN ttEmployee.name = "Ada" ttEmployee.department = "Eng" ttEmployee.salary = 140.
CREATE ttEmployee. ASSIGN ttEmployee.name = "Ben" ttEmployee.department = "Ops" ttEmployee.salary = 95.
CREATE ttEmployee. ASSIGN ttEmployee.name = "Cam" ttEmployee.department = "Eng" ttEmployee.salary = 110.

OPEN QUERY qEmp FOR EACH ttEmployee NO-LOCK
    WHERE ttEmployee.department = "Eng"
    BY ttEmployee.salary DESCENDING.

GET FIRST qEmp.
DO WHILE AVAILABLE ttEmployee:
    PUT UNFORMATTED ttEmployee.name SKIP. /* Ada, Cam */
    GET NEXT qEmp.
END.
CLOSE QUERY qEmp.
