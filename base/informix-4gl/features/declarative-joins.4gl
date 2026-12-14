DATABASE company

MAIN
  DEFINE person_name, dept_name CHAR(20)

  DECLARE emp_dept CURSOR FOR
    SELECT p.name, d.name
      FROM people p, departments d
     WHERE p.department_id = d.id
     ORDER BY p.id
  FOREACH emp_dept INTO person_name, dept_name
    DISPLAY person_name CLIPPED, " - ", dept_name CLIPPED
  END FOREACH
END MAIN
