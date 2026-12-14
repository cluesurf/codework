divert(`-1')dnl
define(`tick', `0')dnl
define(`nextTick', `define(`tick', incr(tick))tick')dnl
define(`repeatTwice', `eval($1 + $1)')dnl
divert(`0')dnl
repeatTwice(`nextTick()')
