divert(`-1')dnl
define(`step', `patsubst(patsubst(patsubst(`$1', `(\([^()]*\) \+ 0)', `\1'), `(0 \+ \([^()]*\))', `\1'), `(\([^()]*\)) \+ 0', `\1')')dnl
define(`simplify', `ifelse(`$1', step(`$1'), `$1', `simplify(step(`$1'))')')dnl
divert(`0')dnl
simplify(`((a + 0) + (0 + b)) + 0')
