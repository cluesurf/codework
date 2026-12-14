WITH [
  { id: 1, name: "Ada", departmentId: 10 },
  { id: 2, name: "Ben", departmentId: 20 },
  { id: 3, name: "Cam", departmentId: 10 }
] AS people,
[
  { id: 10, name: "Eng" },
  { id: 20, name: "Ops" }
] AS departments
UNWIND people AS person
UNWIND departments AS dept
WITH person, dept
WHERE person.departmentId = dept.id
RETURN person.name AS personName, dept.name AS departmentName
ORDER BY person.id ASC;
