set scale 2

proc scaled {value} {
    upvar 1 scale activeScale
    return [expr {$value * $activeScale}]
}

proc withScaleTen {value} {
    set scale 10
    return [scaled $value]
}

puts [withScaleTen 4]
puts [scaled 4]
