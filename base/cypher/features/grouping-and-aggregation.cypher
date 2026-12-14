WITH [
  { dept: "Eng", salary: 100 },
  { dept: "Eng", salary: 140 },
  { dept: "Ops", salary: 90 },
  { dept: "Ops", salary: 110 }
] AS rows
UNWIND rows AS row
WITH row.dept AS department,
     count(*) AS headcount,
     sum(row.salary) AS totalSalary
WHERE totalSalary > 200
RETURN department, headcount, totalSalary;
