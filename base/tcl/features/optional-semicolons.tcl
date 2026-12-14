proc sumPair {a b} {
    set left [expr {$a + 1}]
    set right [expr {$b + 1}]
    return [expr {$left + $right}]
}

puts [sumPair 4 5]
