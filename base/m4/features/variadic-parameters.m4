divert(`-1')dnl
define(`sumAll', `ifelse($#, 0, 0, $#, 1, `$1', `eval($1 + sumAll(shift($@)))')')dnl
divert(`0')dnl
sumAll(1, 2, 3, 4)
