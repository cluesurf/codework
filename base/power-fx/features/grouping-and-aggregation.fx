// Group salaries by department, aggregate headcount and sum, then filter groups
salaries = Table(
    { department: "Eng", salary: 100 },
    { department: "Eng", salary: 140 },
    { department: "Ops", salary: 90 },
    { department: "Ops", salary: 110 }
);

departmentTotals =
    AddColumns(
        GroupBy(salaries, department, members),
        headcount, CountRows(members),
        totalSalary, Sum(members, salary)
    );

// Equivalent to HAVING totalSalary > 200 -> [{ department: "Eng", headcount: 2, totalSalary: 240 }]
highSpendDepartments =
    ShowColumns(
        Filter(departmentTotals, totalSalary > 200),
        department,
        headcount,
        totalSalary
    );
