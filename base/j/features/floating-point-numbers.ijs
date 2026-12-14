NB. IEEE-754 double arithmetic with 1p1 (pi), _ (Infinity), and _. (NaN via 128!:5).
circle_area =: 3 : '1p1 * y * y'

area =: circle_area 2.5
pos_inf =: 1.0 % 0.0
NB. In J, 0 % 0 is 0 by convention while _ - _ yields indeterminate NaN (_. ).
not_a_num =: _ - _
is_nan =: 128!:5 not_a_num

ok =: ((| area - 19.634954084936208) < 1e_12) *. (pos_inf = _) *. is_nan
