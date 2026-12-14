divert(`-1')dnl
define(`add', `ifelse(`$1', `zero', `$2', `s(add(patsubst(`$1', `^s(\(.*\))$', `\1'), `$2'))')')dnl
divert(`0')dnl
add(s(s(zero)), s(zero))
