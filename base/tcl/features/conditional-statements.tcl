proc record_sign {n logVar} {
    upvar 1 $logVar log
    if {$n > 0} {
        lappend log "pos"
    } elseif {$n == 0} {
        lappend log "zero"
    } else {
        lappend log "neg"
    }
}

set log {}
record_sign 5 log
record_sign 0 log
record_sign -2 log
puts $log
