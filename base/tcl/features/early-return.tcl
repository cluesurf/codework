proc first_even {nums} {
    foreach n $nums {
        if {$n % 2 == 0} {
            return $n
        }
    }
    return -1
}

puts [first_even {3 7 8 10}]
puts [first_even {1 3 5}]
