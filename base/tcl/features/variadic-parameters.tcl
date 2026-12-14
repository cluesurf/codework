proc sumAll {args} {
    set total 0
    foreach value $args {
        incr total $value
    }
    return $total
}

puts [sumAll 1 2 3 4]
