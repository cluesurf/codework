MACHINE DepartmentJoin
CONSTANTS people, departments, joined
PROPERTIES
  people = { 1 |-> ("Ada" |-> 10), 2 |-> ("Ben" |-> 20), 3 |-> ("Cam" |-> 10) } &
  departments = { 10 |-> "Eng", 20 |-> "Ops" } &
  joined = %id.(id : 1..3 | prj1(STRING, NAT)(people(id)) |-> departments(prj2(STRING, NAT)(people(id))))
ASSERTIONS
  joined = [("Ada" |-> "Eng"), ("Ben" |-> "Ops"), ("Cam" |-> "Eng")]
END
