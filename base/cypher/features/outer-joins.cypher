MATCH (dept:Department)
WHERE dept.id IN [10, 20, 30]
OPTIONAL MATCH (person:Person)
WHERE person.departmentId = dept.id
RETURN dept.name AS department,
       person.name AS employee
ORDER BY dept.id ASC;
