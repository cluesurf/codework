NB. Booleans (1 true, 0 false) use J's dedicated boolean type tag (3!:0 = 1).
is_ready =: 1
has_error =: 0

r1 =: is_ready *. -. has_error
r2 =: (-. is_ready) +. has_error
r3 =: 0 +. (3 > 5)
is_bool_type =: 1 = 3!:0 is_ready

ok =: (r1 = 1) *. (r2 = 0) *. (r3 = 0) *. is_bool_type
