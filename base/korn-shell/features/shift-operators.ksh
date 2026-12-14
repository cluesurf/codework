#!/usr/bin/env ksh
(( left_shift = 3 << 2 ))
(( arith_right = -16 >> 2 ))
typeset -l -u -i bits32=$(( -16 & 16#FFFFFFFF ))
(( logical_right = bits32 >> 2 ))
print "$left_shift $arith_right $logical_right"
