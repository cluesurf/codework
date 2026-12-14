predicate employee(string name, string dept, int salary) {
  name = "Ada" and dept = "Eng" and salary = 140 or
  name = "Ben" and dept = "Ops" and salary = 95 or
  name = "Cam" and dept = "Eng" and salary = 110
}

from string name, int salary
where employee(name, "Eng", salary)
select name order by salary desc
