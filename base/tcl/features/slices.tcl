set values {10 20 30 40 50}
set mid [lrange $values 1 3]
set total 0
foreach n $mid {
    incr total $n
}
puts $total
