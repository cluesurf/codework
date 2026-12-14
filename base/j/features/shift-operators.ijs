NB. 33 b. performs logical bit shifts and 34 b. performs signed arithmetic shifts.
left_shift =: 2 (33 b.) 3                        NB. 12
arith_right =: _2 (34 b.) _16                    NB. _4
mask32 =: 16bffffffff
logical_right =: _2 (33 b.) mask32 (17 b.) _16   NB. 1073741820

ok =: (left_shift = 12) *. (arith_right = _4) *. (logical_right = 1073741820)
