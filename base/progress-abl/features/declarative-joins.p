/* Multi-table FOR EACH expresses declarative inner joins directly in ABL */
DEFINE TEMP-TABLE ttDepartment NO-UNDO
    FIELD id   AS INTEGER
    FIELD name AS CHARACTER
    INDEX idxPk IS PRIMARY UNIQUE id.

DEFINE TEMP-TABLE ttPerson NO-UNDO
    FIELD id     AS INTEGER
    FIELD name   AS CHARACTER
    FIELD deptId AS INTEGER
    INDEX idxPk IS PRIMARY UNIQUE id.

CREATE ttDepartment. ASSIGN ttDepartment.id = 10 ttDepartment.name = "Eng".
CREATE ttDepartment. ASSIGN ttDepartment.id = 20 ttDepartment.name = "Ops".
CREATE ttPerson. ASSIGN ttPerson.id = 1 ttPerson.name = "Ada" ttPerson.deptId = 10.
CREATE ttPerson. ASSIGN ttPerson.id = 2 ttPerson.name = "Ben" ttPerson.deptId = 20.
CREATE ttPerson. ASSIGN ttPerson.id = 3 ttPerson.name = "Cam" ttPerson.deptId = 10.

FOR EACH ttPerson NO-LOCK BY ttPerson.id,
    FIRST ttDepartment NO-LOCK WHERE ttDepartment.id = ttPerson.deptId:
    PUT UNFORMATTED ttPerson.name " -> " ttDepartment.name SKIP.
END.
