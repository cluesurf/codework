divert(`-1')
dnl Binary trees benchmark in M4 using binary-split iteration loop
define(`TREE_CHECK', `ifelse(eval($1 <= 0), 1, 1, `eval(1 + TREE_CHECK(eval($1 - 1)) + TREE_CHECK(eval($1 - 1)))')')
define(`POW2', `ifelse(eval($1 <= 0), 1, 1, `eval(2 * POW2(eval($1 - 1)))')')
define(`SUM_RANGE', `ifelse(eval($1 == $2), 1, `define(`_CHK', eval(_CHK + TREE_CHECK($3)))', `SUM_RANGE($1, eval(($1 + $2) / 2), $3)SUM_RANGE(eval(($1 + $2) / 2 + 1), $2, $3)')')
define(`DEPTH_LOOP', `ifelse(eval($1 <= $2), 1, `define(`_IT', POW2(eval($2 - $1 + 4)))define(`_CHK', 0)SUM_RANGE(1, _IT, $1)_IT	 trees of depth $1	 check: _CHK
DEPTH_LOOP(eval($1 + 2), $2)')')
define(`RUN_BINARY_TREES', `define(`_MAXD', ifelse(eval($1 < 6), 1, 6, $1))define(`_STRETCH', eval(_MAXD + 1))stretch tree of depth _STRETCH	 check: TREE_CHECK(_STRETCH)
DEPTH_LOOP(4, _MAXD)long lived tree of depth _MAXD	 check: TREE_CHECK(_MAXD)')
divert(`0')dnl
