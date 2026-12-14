divert(`-1')dnl
dnl Define doubleValue(n) to double its integer argument
define(`doubleValue', `eval($1 * 2)')dnl returns 2 * n
divert(`0')dnl
doubleValue(21)
