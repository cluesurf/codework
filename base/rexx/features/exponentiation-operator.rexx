/* In REXX, ** is left-associative and prefix minus binds tighter than ** */
say 3 ** 4
say 2 ** 3 ** 2
say 2 ** (3 ** 2)
say -2 ** 2
say -(2 ** 2)
exit 0
