STAR JOIN
  /SELECT d.dept_name, p.name
  /FROM 'departments.sav' AS d
  /JOIN 'people.sav' AS p
    ON d.dept_id = p.dept_id
  /OUTFILE FILE=*.
LIST VARIABLES=dept_name name.
EXECUTE.
