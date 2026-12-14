Imports System
Imports System.Linq

Module Program
    Sub Main()
        Dim employees = {
            New With {.Name = "Ada", .Department = "Eng", .Salary = 140},
            New With {.Name = "Ben", .Department = "Ops", .Salary = 95},
            New With {.Name = "Cam", .Department = "Eng", .Salary = 110}
        }
        Dim names =
            From employee In employees
            Where employee.Department = "Eng"
            Order By employee.Salary Descending
            Select employee.Name

        Console.WriteLine(String.Join(", ", names))
    End Sub
End Module
