NB. Dyadic copy (#) filters a vector in one pass aligned with a boolean mask.
values =: 10 20 30 40 50
mask =: 1 0 1 0 1

kept =: mask # values        NB. 10 30 50
empty =: 0 0 0 # 1 2 3       NB. empty numeric vector
ok =: (kept -: 10 30 50) *. (0 = # empty)
