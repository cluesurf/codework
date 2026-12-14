DATA LIST FREE / dept (A8) salary (F8.0).
BEGIN DATA
Eng 100
Eng 140
Ops 90
Ops 110
END DATA.
AGGREGATE OUTFILE=*
  /BREAK=dept
  /headcount=N
  /total_salary=SUM(salary).
SELECT IF (total_salary > 200).
LIST VARIABLES=dept headcount total_salary.
EXECUTE.
