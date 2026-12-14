DATABASE company

MAIN
  DEFINE emp_name CHAR(20)

  DECLARE eng_curs CURSOR FOR
    SELECT name
      FROM employees
     WHERE department = "Eng"
     ORDER BY salary DESC
  FOREACH eng_curs INTO emp_name
    DISPLAY emp_name CLIPPED
  END FOREACH
END MAIN
