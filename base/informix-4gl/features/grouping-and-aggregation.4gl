DATABASE company

MAIN
  DEFINE dept CHAR(10)
  DEFINE headcount, total_salary INTEGER

  DECLARE sal_curs CURSOR FOR
    SELECT department, COUNT(*), SUM(salary)
      FROM salaries
     GROUP BY department
    HAVING SUM(salary) > 200
  FOREACH sal_curs INTO dept, headcount, total_salary
    DISPLAY dept CLIPPED, " ", headcount, " ", total_salary
  END FOREACH
END MAIN
