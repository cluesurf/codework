proc running_total {start} {
    set total $start
    while {1} {
        set delta [yield $total]
        incr total $delta
    }
}

puts [coroutine acc running_total 10]
puts [acc 5]
puts [acc 3]
