predicate salaryRow(string dept, int amount) {
  dept = "Eng" and amount = 100 or
  dept = "Eng" and amount = 140 or
  dept = "Ops" and amount = 90 or
  dept = "Ops" and amount = 110
}

from string dept, int headcount, int totalSalary
where
  headcount = count(int a | salaryRow(dept, a)) and
  totalSalary = sum(int a | salaryRow(dept, a) | a) and
  totalSalary > 200
select dept, headcount, totalSalary
