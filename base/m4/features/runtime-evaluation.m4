divert(`-1')dnl
define(`lhs', `6')dnl
define(`rhs', `7')dnl
define(`expr_text', lhs` * 'rhs)dnl
divert(`0')dnl
eval(expr_text)
