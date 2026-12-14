set maskA 0b1100
set maskB 0b1010
puts [expr {$maskA & $maskB}]
puts [expr {$maskA | $maskB}]
puts [expr {$maskA ^ $maskB}]
puts [expr {(~$maskA) & 0b1111}]
