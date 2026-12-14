type Employee =
    { Name: string
      Dept: string
      Salary: int }

let employees =
    [ { Name = "Ada"; Dept = "Eng"; Salary = 140 }
      { Name = "Ben"; Dept = "Ops"; Salary = 95 }
      { Name = "Cam"; Dept = "Eng"; Salary = 110 } ]

let engineers =
    query {
        for employee in employees do
            where (employee.Dept = "Eng")
            sortByDescending employee.Salary
            select employee.Name
    }
    |> Seq.toList

printfn "%A" engineers
