person(1, "Ada", 10).
person(2, "Ben", 20).
person(3, "Cam", 10).

department(10, "Eng").
department(20, "Ops").

person_department(Id, Name, DeptName) :-
  person(Id, Name, DeptId),
  department(DeptId, DeptName).
