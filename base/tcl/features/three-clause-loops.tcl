set total 0
for {set x 1} {$x < 100} {set x [expr {$x * 2}]} {
    incr total $x
}
puts $total
