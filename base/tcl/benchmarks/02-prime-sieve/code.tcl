proc sieve_primes {limit} {
    if {$limit < 2} {
        return [list 0 0 0]
    }
    set flags [lrepeat [expr {$limit + 1}] 1]
    lset flags 0 0
    lset flags 1 0

    set p 2
    while {$p * $p <= $limit} {
        if {[lindex $flags $p]} {
            for {set m [expr {$p * $p}]} {$m <= $limit} {incr m $p} {
                lset flags $m 0
            }
        }
        incr p
    }

    set count 0
    set last_prime 0
    set sum 0
    for {set i 2} {$i <= $limit} {incr i} {
        if {[lindex $flags $i]} {
            incr count
            set last_prime $i
            incr sum $i
        }
    }
    return [list $count $last_prime $sum]
}
