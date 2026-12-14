salary("Eng", 100).
salary("Eng", 140).
salary("Ops", 90).
salary("Ops", 110).

dept_totals(Dept, Headcount, Total) :-
  salary(Dept, Pay)
  |> do fn:group_by(Dept),
     let Headcount = fn:count(),
     let Total = fn:sum(Pay).

large_dept(Dept, Headcount, Total) :-
  dept_totals(Dept, Headcount, Total),
  :gt(Total, 200).
