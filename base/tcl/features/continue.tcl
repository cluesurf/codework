set items {3 -1 4 -2 5}
set total 0
foreach item $items {
    if {$item < 0} {
        continue
    }
    incr total $item
}
puts $total
