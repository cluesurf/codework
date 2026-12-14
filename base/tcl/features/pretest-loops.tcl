proc halvings {n} {
    set count 0
    while {$n > 1} {
        set n [expr {$n / 2}]
        incr count
    }
    return $count
}

puts [halvings 1]
puts [halvings 16]
