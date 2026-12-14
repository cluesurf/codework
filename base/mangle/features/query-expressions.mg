employee("Ada", "Eng", 140).
employee("Ben", "Ops", 95).
employee("Cam", "Eng", 110).

eng_salary(Name, Pay) :-
  employee(Name, "Eng", Pay).

top_eng_pay(MaxPay) :-
  eng_salary(_, Pay)
  |> do fn:group_by(),
     let MaxPay = fn:max(Pay).

top_eng_name(Name) :-
  eng_salary(Name, Pay),
  top_eng_pay(Pay).
