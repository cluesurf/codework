CREATE CURSOR people (id I, name C(10), departmentId I)
INSERT INTO people VALUES (1, "Ada", 10)
INSERT INTO people VALUES (2, "Ben", 20)
INSERT INTO people VALUES (3, "Cam", 10)

CREATE CURSOR departments (id I, name C(10))
INSERT INTO departments VALUES (10, "Eng")
INSERT INTO departments VALUES (20, "Ops")

SELECT p.name AS person, d.name AS department ;
  FROM people p ;
  INNER JOIN departments d ON p.departmentId = d.id ;
  ORDER BY p.id ;
  INTO CURSOR joined
BROWSE
