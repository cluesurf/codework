department(10, "Eng", 500000).
member(10, "Ada", "ada@example.com").
member(10, "Cam", "cam@example.com").

# Projects only department name and member names, omitting budget and email.
department_view(Id, View) :-
  department(Id, DeptName, _),
  member(Id, MemberName, _)
  |> do fn:group_by(Id, DeptName),
     let Members = fn:collect({ /name: MemberName }),
     let View = { /name: DeptName, /members: Members }.
