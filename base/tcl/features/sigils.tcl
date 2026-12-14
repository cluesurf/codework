# Tcl uses the $ sigil to dereference scalars, list values, and array entries
set count 2
set scores [list 10 20]
set meta(active) 1

set total [expr {$count + [llength $scores]}]
puts "active=$meta(active) total=$total"
