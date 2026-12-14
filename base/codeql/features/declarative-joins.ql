predicate person(int id, string name, int deptId) {
  id = 1 and name = "Ada" and deptId = 10 or
  id = 2 and name = "Ben" and deptId = 20 or
  id = 3 and name = "Cam" and deptId = 10
}

predicate department(int deptId, string deptName) {
  deptId = 10 and deptName = "Eng" or
  deptId = 20 and deptName = "Ops"
}

from int id, string name, int deptId, string deptName
where person(id, name, deptId) and department(deptId, deptName)
select name, deptName order by id asc
