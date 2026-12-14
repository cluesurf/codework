let departments = [
  [department_id, department];
  [10, "Eng"]
  [20, "Ops"]
  [30, "Legal"]
]

let people = [
  [id, employee, department_id];
  [1, "Ada", 10]
  [2, "Ben", 20]
]

let joined = (
  $departments
  | join --left $people department_id
  | select department employee
)

print $joined
