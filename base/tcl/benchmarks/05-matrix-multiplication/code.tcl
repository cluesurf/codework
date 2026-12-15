proc multiply_matrices_file {file_path} {
    set channel [open $file_path r]
    set content [read $channel]
    close $channel

    set tokens [regexp -all -inline {\S+} $content]
    set n [expr {int([lindex $tokens 0])}]
    set count [expr {$n * $n}]
    set left [list]
    set right [list]
    for {set i 0} {$i < $count} {incr i} {
        lappend left [expr {double([lindex $tokens [expr {1 + $i}]])}]
        lappend right [expr {double([lindex $tokens [expr {1 + $count + $i}]])}]
    }

    set product [lrepeat $count 0.0]
    for {set row 0} {$row < $n} {incr row} {
        set row_off [expr {$row * $n}]
        for {set pivot 0} {$pivot < $n} {incr pivot} {
            set factor [lindex $left [expr {$row_off + $pivot}]]
            set piv_off [expr {$pivot * $n}]
            for {set col 0} {$col < $n} {incr col} {
                set idx [expr {$row_off + $col}]
                lset product $idx [expr {[lindex $product $idx] + $factor * [lindex $right [expr {$piv_off + $col}]]}]
            }
        }
    }

    set tr 0.0
    for {set row 0} {$row < $n} {incr row} {
        set tr [expr {$tr + [lindex $product [expr {$row * $n + $row}]]}]
    }
    set total_sum 0.0
    foreach value $product {
        set total_sum [expr {$total_sum + $value}]
    }
    set mid [expr {$n / 2}]
    set c00 [lindex $product 0]
    set cmid [lindex $product [expr {$mid * $n + $mid}]]
    set clast [lindex $product [expr {$count - 1}]]

    return [format "size %d\ntrace %.6f\nsum %.6f\ncorners %.6f %.6f %.6f" $n $tr $total_sum $c00 $cmid $clast]
}
