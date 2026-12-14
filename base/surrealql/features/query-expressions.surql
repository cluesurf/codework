LET $employees = [
  { name: "Ada", department: "Eng", salary: 140 },
  { name: "Ben", department: "Ops", salary: 95 },
  { name: "Cam", department: "Eng", salary: 110 },
];

SELECT VALUE name
FROM $employees
WHERE department == "Eng"
ORDER BY salary DESC;
