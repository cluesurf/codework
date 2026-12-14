oo::class create Rectangle {
    variable width height area
    constructor {w h} {
        if {$w <= 0 || $h <= 0} {
            error "dimensions must be positive"
        }
        set width $w
        set height $h
        set area [expr {$w * $h}]
    }
    method area {} { return $area }
}

set rect [Rectangle new 3 6]
puts [$rect area]
puts [catch {Rectangle new -1 4}]
