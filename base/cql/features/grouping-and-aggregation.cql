typeside Ty = literal {
  imports sql
  java_functions
    addInt : Integer, Integer -> Integer = "return input[0] + input[1];"
}

schema Payroll = literal : Ty {
  entities DeptSummary
  attributes dept : DeptSummary -> Varchar headcount : DeptSummary -> Integer totalSalary : DeptSummary -> Integer
}

instance Grouped = literal : Payroll {
  generators eng : DeptSummary
  equations
    eng.dept = "Eng"
    eng.headcount = 2
    eng.totalSalary = addInt(100, 140)
}
