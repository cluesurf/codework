NB. Tacit composition chains sum (+/) after square (*:) without naming arguments.
sum_of_squares =: +/ @: *:

r1 =: sum_of_squares 1 2 3 4   NB. 30
r2 =: sum_of_squares 3 4       NB. 25
ok =: (r1 = 30) *. (r2 = 25)
