#!/usr/bin/env ksh
call_counter=0
function get_index {
    (( call_counter += 1 ))
    print 1
}

function bump_slot {
    typeset -n target=$1
    (( target[${ get_index; }] += 5 ))
}

counts=(10 20 30)
bump_slot counts
print "slot1=${counts[1]} calls=$call_counter"
