set ticks 0
proc nextTick {} {
    global ticks
    incr ticks
    return $ticks
}

proc repeatTwice {valueExpression} {
    set first [uplevel 1 $valueExpression]
    set second [uplevel 1 $valueExpression]
    return [expr {$first + $second}]
}

puts [repeatTwice {nextTick}]
