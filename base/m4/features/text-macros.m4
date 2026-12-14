divert(`-1')dnl
define(`MAX_VALUE', `ifelse(eval(($1) > ($2)), 1, `eval($1)', `eval($2)')')dnl
divert(`0')dnl
MAX_VALUE(10, 25)
MAX_VALUE(3 + 4, 6)
