proc sumThree {first second third} {
    return [expr {$first + $second + $third}]
}

set numbers [list 4 5 6]
puts [sumThree {*}$numbers]
