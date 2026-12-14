set probeCount 0
proc probeSideEffect {} {
    global probeCount
    incr probeCount
    return 1
}

proc safeDivides {divisor dividend} {
    return [expr {$divisor != 0 && ($dividend % $divisor == 0)}]
}

puts [safeDivides 0 10]
puts [expr {1 || [probeSideEffect]}]
puts "probeCount=$probeCount"
