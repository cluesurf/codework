namespace eval calc {
    variable base 10
    proc addBase {x} {
        variable base
        return [expr {$x + $base}]
    }
}

proc caller {} {
    set base 100
    return [calc::addBase 5]
}

puts [caller]
