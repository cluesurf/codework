CREATE CURSOR departments (id I, name C(10))
INSERT INTO departments VALUES (10, "Eng")
INSERT INTO departments VALUES (20, "Ops")
INSERT INTO departments VALUES (30, "Legal")

CREATE CURSOR people (id I, name C(10), departmentId I)
INSERT INTO people VALUES (1, "Ada", 10)
INSERT INTO people VALUES (2, "Ben", 20)

SELECT d.name AS department, p.name AS employee ;
  FROM departments d ;
  LEFT OUTER JOIN people p ON d.id = p.departmentId ;
  ORDER BY d.id ;
  INTO CURSOR dept_roster
BROWSE
