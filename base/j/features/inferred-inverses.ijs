NB. Power ^:_1 automatically inverts compositions built from invertible primitives.
c_to_f =: (32&+) @: (1.8&*)
f_to_c =: c_to_f ^:_1

r1 =: f_to_c 212.0   NB. 100
r2 =: f_to_c 32.0    NB. 0
ok =: ((| r1 - 100.0) < 1e_12) *. ((| r2 - 0.0) < 1e_12)
