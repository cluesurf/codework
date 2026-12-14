CREATE CURSOR employees (name C(10), department C(10), salary I)
INSERT INTO employees VALUES ("Ada", "Eng", 140)
INSERT INTO employees VALUES ("Ben", "Ops", 95)
INSERT INTO employees VALUES ("Cam", "Eng", 110)

SELECT name ;
  FROM employees ;
  WHERE ALLTRIM(department) == "Eng" ;
  ORDER BY salary DESC ;
  INTO CURSOR top_eng
BROWSE
