let people = [
  [id, name, department_id];
  [1, "Ada", 10]
  [2, "Ben", 20]
  [3, "Cam", 10]
]

let departments = [
  [department_id, department];
  [10, "Eng"]
  [20, "Ops"]
]

let joined = (
  $people
  | join $departments department_id
  | sort-by id
  | select name department
)

print $joined
