NB. Under (&.) transforms a selected slice and automatically inverts the projection.
items =: 10 20 30 40

r1 =: (1&+) &. (2&{.) items
r2 =: (2&*) &. (0 2&{) 1 2 3 4

ok =: (r1 -: 11 21 30 40) *. (r2 -: 2 2 6 4)
