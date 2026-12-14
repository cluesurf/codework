#!/usr/bin/env ksh
function circle_area {
    typeset -F radius=$1
    print $(( 3.141592653589793 * radius * radius ))
}

circle_area 2.5
float pos_inf not_num
(( pos_inf = 1.0 / 0.0, not_num = 0.0 / 0.0 ))
print "inf=$pos_inf nan=$not_num nan_self_neq=$(( not_num != not_num ))"
