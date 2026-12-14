sig Department {
  deptId: one Int,
  deptName: one String
}

sig Person {
  personId: one Int,
  personName: one String,
  dept: one Department
}

fun personDepartments: String -> String {
  ~personName . dept . deptName
}

run { some personDepartments } for 3, 6 Int
