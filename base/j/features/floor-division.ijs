NB. Floor division (<. @: %) rounds quotients toward negative infinity.
floor_div =: <. @: %
trunc_div =: (*@:% * <.@:|@:%)

r1 =: 7 floor_div 2        NB. 3
r2 =: _7 floor_div 2       NB. _4 (whereas _7 trunc_div 2 is _3)
r3 =: _7 floor_div _2      NB. 3
r_trunc =: _7 trunc_div 2  NB. _3
ok =: (r1 = 3) *. (r2 = _4) *. (r3 = 3) *. (r_trunc = _3)
