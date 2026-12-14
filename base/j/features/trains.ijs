NB. Adjacent verbs group automatically into tacit forks with shared argument routing.
range =: >./ - <./

r1 =: range 4 15 2 9   NB. 13
r2 =: range 7 7 7      NB. 0
ok =: (r1 = 13) *. (r2 = 0)
