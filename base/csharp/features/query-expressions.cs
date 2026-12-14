using System;
using System.Linq;

var employees = new[]
{
    new { Name = "Ada", Dept = "Eng", Salary = 140 },
    new { Name = "Ben", Dept = "Ops", Salary = 95 },
    new { Name = "Cam", Dept = "Eng", Salary = 110 },
};

var names =
    from employee in employees
    where employee.Dept == "Eng"
    orderby employee.Salary descending
    select employee.Name;

Console.WriteLine(string.Join(", ", names));
