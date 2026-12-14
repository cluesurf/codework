DATABASE company

MAIN
  DEFINE dept_name, person_name CHAR(20)

  DECLARE outer_curs CURSOR FOR
    SELECT d.name, p.name
      FROM departments d, OUTER people p
     WHERE d.id = p.department_id
     ORDER BY d.id
  FOREACH outer_curs INTO dept_name, person_name
    DISPLAY dept_name CLIPPED, " -> ", person_name CLIPPED
  END FOREACH
END MAIN
