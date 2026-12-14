CREATE CURSOR salaries (department C(10), salary I)
INSERT INTO salaries VALUES ("Eng", 100)
INSERT INTO salaries VALUES ("Eng", 140)
INSERT INTO salaries VALUES ("Ops", 90)
INSERT INTO salaries VALUES ("Ops", 110)

SELECT department, COUNT(*) AS headcount, SUM(salary) AS totalSalary ;
  FROM salaries ;
  GROUP BY department ;
  HAVING SUM(salary) > 200 ;
  INTO CURSOR summary
BROWSE
