/* OPEN QUERY with OUTER-JOIN preserves parent rows that have no matching child row */
DEFINE TEMP-TABLE ttDepartment NO-UNDO FIELD id AS INTEGER FIELD name AS CHARACTER.
DEFINE TEMP-TABLE ttPerson     NO-UNDO FIELD id AS INTEGER FIELD name AS CHARACTER FIELD deptId AS INTEGER.
DEFINE QUERY qDept FOR ttDepartment, ttPerson.

CREATE ttDepartment. ASSIGN ttDepartment.id = 10 ttDepartment.name = "Eng".
CREATE ttDepartment. ASSIGN ttDepartment.id = 20 ttDepartment.name = "Ops".
CREATE ttDepartment. ASSIGN ttDepartment.id = 30 ttDepartment.name = "Legal".
CREATE ttPerson. ASSIGN ttPerson.id = 1 ttPerson.name = "Ada" ttPerson.deptId = 10.
CREATE ttPerson. ASSIGN ttPerson.id = 2 ttPerson.name = "Ben" ttPerson.deptId = 20.

OPEN QUERY qDept FOR EACH ttDepartment NO-LOCK,
    EACH ttPerson OUTER-JOIN NO-LOCK WHERE ttPerson.deptId = ttDepartment.id.

GET FIRST qDept.
DO WHILE AVAILABLE ttDepartment:
    PUT UNFORMATTED ttDepartment.name " -> "
        (IF AVAILABLE ttPerson THEN ttPerson.name ELSE "?") SKIP.
    GET NEXT qDept.
END.
CLOSE QUERY qDept.
