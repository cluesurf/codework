CREATE department:10 SET name = "Eng";
CREATE department:20 SET name = "Ops";

CREATE person:1 SET name = "Ada", department = department:10;
CREATE person:2 SET name = "Ben", department = department:20;
CREATE person:3 SET name = "Cam", department = department:10;

SELECT name, department.name AS department_name
FROM person
ORDER BY id ASC;
