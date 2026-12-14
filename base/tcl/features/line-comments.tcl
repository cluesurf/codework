# Double an integer value and return the result
proc doubleValue {n} {
    return [expr {2 * $n}] ;# Multiply the input by 2
}

puts [doubleValue 21]
